From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Mon, 01 Feb 2021 15:07:45 +0000
Message-ID: <111570.c770924755@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-770924755
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added `pkgs.php` package to the systemPackages and I've stopped the phpfpm service (`systemctl stop phpfpm.slice`). Then I created the following file:
```
[global]
daemonize = no
error_log = syslog


[phpdemo]
catch_workers_output = yes
group = phpdemo
listen = /run/phpfpm/phpdemo.sock
listen.owner = nginx
php_admin_flag[log_errors] = yes
php_admin_value[error_log] = stderr
pm = dynamic
pm.max_children = 32
pm.max_requests = 500
pm.max_spare_servers = 5
pm.min_spare_servers = 2
pm.start_servers = 2
user = phpdemo

[phpdemo2]
catch_workers_output = yes
group = phpdemo2
listen = /run/phpfpm/phpdemo2.sock
listen.owner = nginx
php_admin_flag[log_errors] = yes
php_admin_value[error_log] = stderr
pm = dynamic
pm.max_children = 32
pm.max_requests = 500
pm.max_spare_servers = 5
pm.min_spare_servers = 2
pm.start_servers = 2
user = phpdemo2

[phpdemo3]
catch_workers_output = yes
group = phpdemo3
listen = /run/phpfpm/phpdemo3.sock
listen.owner = nginx
php_admin_flag[log_errors] = yes
php_admin_value[error_log] = stderr
pm = dynamic
pm.max_children = 32
pm.max_requests = 500
pm.max_spare_servers = 5
pm.min_spare_servers = 2
pm.start_servers = 2
user = phpdemo3
```
and run the php-fpm master process with `php-fpm --fpm-config phpfpm.conf`. This correctly spawns 1 master process and 6 child processes:

https://user-images.githubusercontent.com/7062631/106476668-965e2380-64a7-11eb-9921-0ba1b983e297.png
