#!/bin/bash
touch flights.txt passengers.txt

while true; do
    echo ""
    echo "=== AIRLINE SYSTEM ==="
    echo "1. Add Flight"
    echo "2. View Flights"
    echo "3. Book Ticket"
    echo "4. Cancel Ticket"
    echo "5. Check Availability"
    echo "6. Modify Schedule"
    echo "7. Total Revenue"
    echo "8. Exit"
    read -p "Enter choice: " choice

    case $choice in
        1)  
            read -p "Code: " code
            read -p "Destination: " dest
            read -p "Date: " date
            read -p "Total Seats: " total
            read -p "Price: " price
            # Save as: Code Dest Date Total Booked Price
            echo "$code $dest $date $total 0 $price" >> flights.txt
            echo "Flight Added."
            ;;

        2)  
            echo "Code Dest Date Total Booked Price"
            cat flights.txt
            ;;

        3)  
            read -p "Enter Flight Code: " target_code
            read -p "Enter Passenger Name: " name
            
            found=0
            > temp.txt 

            while read -r code dest date total booked price; do
                if [ "$code" == "$target_code" ]; then
                    if [ "$booked" -lt "$total" ]; then
                        booked=$((booked + 1))
                        echo "$code $name" >> passengers.txt
                        found=1
                        echo "Booking Successful!"
                    else
                        echo "Flight Full!"
                    fi
                fi
                echo "$code $dest $date $total $booked $price" >> temp.txt
            done < flights.txt

            
            mv temp.txt flights.txt
            
            if [ $found -eq 0 ]; then echo "Flight not found or Full."; fi
            ;;

        4)  
            read -p "Enter Flight Code: " target_code
            read -p "Enter Passenger Name: " name
            
            grep -v "$target_code $name" passengers.txt > temp_pass.txt
            mv temp_pass.txt passengers.txt

            # 2. Decrease booked count in flights.txt
            > temp.txt
            while read -r code dest date total booked price; do
                if [ "$code" == "$target_code" ]; then
                    if [ "$booked" -gt 0 ]; then
                        booked=$((booked - 1))
                    fi
                fi
                echo "$code $dest $date $total $booked $price" >> temp.txt
            done < flights.txt
            mv temp.txt flights.txt
            echo "Cancellation processed."
            ;;

        5) 
            echo "Code  Available"
            while read -r code dest date total booked price; do
                avail=$((total - booked))
                echo "$code   $avail"
            done < flights.txt
            ;;

        6)
            read -p "Enter Flight Code: " target_code
            read -p "Enter New Date: " new_date
            
            > temp.txt
            while read -r code dest date total booked price; do
                if [ "$code" == "$target_code" ]; then
                    date="$new_date" # Update variable
                fi
                echo "$code $dest $date $total $booked $price" >> temp.txt
            done < flights.txt
            mv temp.txt flights.txt
            echo "Schedule Updated."
            ;;

        7) 
            total_rev=0
            while read -r code dest date total booked price; do
                flight_rev=$((booked * price))
                total_rev=$((total_rev + flight_rev))
            done < flights.txt
            echo "Total Revenue: $total_rev"
            ;;

        8) exit 0 ;;
        *) echo "Invalid option" ;;
    esac
done
