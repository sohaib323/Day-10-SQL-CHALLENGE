Day 10 (13/11): CASE Statements

### Practice Questions:

1. Categorise patients as 'High', 'Medium', or 'Low' satisfaction based on their scores.
2. Label staff roles as 'Medical' or 'Support' based on role type.
3. Create age groups for patients (0-18, 19-40, 41-65, 65+).


select patient_id,service,
case
when satisfaction > 80 then 'High'
when satisfaction between 70 and 75 then 'Medium'
else 'Low'
end as categories
from patients;
 

select role,
case 
when role in('nurse_assistant','doctor') then 'Medical'
else 'support'
end as label
from staff;


SELECT 
 patient_id,
name,
age,
CASE
WHEN age BETWEEN 0 AND 18 THEN '0-18'
WHEN age BETWEEN 19 AND 40 THEN '19-40'
WHEN age BETWEEN 41 AND 65 THEN '41-65'
WHEN age > 65 THEN '65+'
ELSE 'Unknown'
END AS age_group
FROM patients;

### Daily Challenge:

**Question:** Create a service performance report showing service name, total patients admitted, and
a performance category based on the following: 'Excellent'
if avg satisfaction >= 85, 'Good' if >= 75, 'Fair' if >= 65, otherwise 'Needs Improvement'. 
Order by average satisfaction descending.

select service,
sum(patients_admitted),
case 
when avg(patient_satisfaction) >=85 then 'Good'
when avg(patient_satisfaction)>=75 then 'Fair'
when avg(patient_satisfaction)>=65 then 'Average'
else 'Needs Improvment'
end average_satisfaction
from services_weekly
group by service
order by average_satisfaction desc;















