#!/bin/bash
apt-get update -y
apt-get install -y apache2 git
ufw allow 'Apache Full'

cd /var/www/html

# Remove default files
rm -rf *

# Clone your repo
git clone https://github.com/vipin416/terraform-snake.git .

# Restart Apache
systemctl restart apache2