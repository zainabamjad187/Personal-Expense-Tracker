#!/bin/bash

FILE="expenses.txt"

while true
do
    echo "================================"
    echo "     PERSONAL EXPENSE TRACKER"
    echo "================================"
    echo "1. Add Expense"
    echo "2. View All Expenses"
    echo "3. View Expenses by Category"
    echo "4. Total Expenses"
    echo "5. Exit"
    echo "================================"

    read -p "Enter your choice: " choice

    case $choice in

    1)
        echo "Select Category:"
        echo "1. Food"
        echo "2. Transport"
        echo "3. Education"
        echo "4. Shopping"
        echo "5. Bills"
        echo "6. Health"
        echo "7. Other"

        read -p "Enter category number: " cat

        case $cat in
            1) category="Food" ;;
            2) category="Transport" ;;
            3) category="Education" ;;
            4) category="Shopping" ;;
            5) category="Bills" ;;
            6) category="Health" ;;
            7) category="Other" ;;
            *) echo "Invalid Category"
           continue ;;
        esac

        read -p "Enter expense name: " name
        read -p "Enter amount: " amount

        if [[ ! "$amount" =~ ^[0-9]+([.][0-9]{1,2})?$ ]] || [[ "$amount" == "0" ]] || [[ "$amount" == "0.00" ]]
        then
            echo "Invalid amount!"
        else
            echo "$category | $name | $amount" >> "$FILE"
            echo "Expense Added Successfully!"
        fi
        ;;

    2)
      echo "=============================================="
    echo "              EXPENSE RECORDS"
    echo "=============================================="

    if [ -f "$FILE" ]; then

        printf "%-8s %-15s %-15s %-10s\n" "Sr.No" "Category" "Name" "Amount"

        echo "----------------------------------------------"

        awk -F ' \\| ' '{
            printf "%-8d %-15s %-15s Rs. %-10s\n", NR, $1, $2, $3
        }' "$FILE"

        echo "----------------------------------------------"

    else
        echo "No expenses found!"
    fi
    ;;
      
3)
        read -p "Enter category name: " search

        if [ -f "$FILE" ]; then
            grep -i "^$search |" "$FILE" || echo "No expense found!"
        else
            echo "No expenses found!"
        fi
        ;;

    4)
        echo "----- TOTAL EXPENSES -----"

        if [ -f "$FILE" ]; then
            awk -F ' \\| ' '{sum += $3} END {print "Total Expense: Rs.", sum+0}' "$FILE"
        else
            echo "Total Expense: Rs. 0"
        fi
        ;;

    5)
        echo "Thank You for Using Expense Tracker!"
        break
        ;;

    *)
        echo "Invalid Choice! Try Again."
        ;;

    esac

    echo ""
done
