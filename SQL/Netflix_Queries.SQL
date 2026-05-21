create database Netflix_db;
use Netflix_db;

Show tables;
select * from netflix_cleaned limit 5;

-- Total Movies vs TV shows
select type, count(*) as total
from netflix_cleaned
group by type;

-- Top 10 countries
select country, count(*) as total
from netflix_cleaned 
group by country
order by total desc
limit 10;


-- Most common ratings
select rating, count(*) as total
from netflix_cleaned
group by rating
order by total DESC;


-- content added per year 
select year_added, count(*) as total
from netflix_cleaned
group by year_added
order by year_added;

-- movies released after 2020
select title, release_year
from netflix_cleaned
where release_year >= 2020;

-- only indian content
select title, country
from netflix_cleaned
where country like '%India%';

-- Top directors
select director, count(*) as total
from netflix_cleaned
group by director
order by total desc
limit 10;

-- Longest Movies
select title, duration_num
from netflix_cleaned
order by duration_num DESC
limit 10;

