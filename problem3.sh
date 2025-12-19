#!/bin/bash

pass_count=0
fail_count=0

read -p "Enter number of students: " n

for ((i=1; i<=n; i++))
do
    echo "Student $i"
    read -p "Enter Student ID: " id
      read -p "Enter marks of Subject 1: " m1
       read -p "Enter marks of Subject 2: " m2
     read -p "Enter marks of Subject 3: " m3

    total=$((m1 + m2 + m3))
      percentage=$((total * 100 / 300))

      if [ $percentage -ge 80 ]; then
          grade="A+"
         result="Pass"
        ((pass_count++))
    elif [ $percentage -ge 70 ]; then
        grade="A"
           result="Pass"
        ((pass_count++))
      elif [ $percentage -ge 60 ]; then
        grade="B"
          result="Pass"
        ((pass_count++))
    elif [ $percentage -ge 50 ]; then
          grade="C"
        result="Pass"
        ((pass_count++))
       else
           grade="F"
        result="Fail"
        ((fail_count++))
    fi
 
         echo "Student ID: $id"
        echo "Total Marks: $total"
       echo "Percentage: $percentage%"
     echo "Grade: $grade"
     echo "Result: $result"
     echo "------------------------"
done

echo "Final Summary"
echo "Total Passed Students: $pass_count"
echo "Total Failed Students: $fail_count"
