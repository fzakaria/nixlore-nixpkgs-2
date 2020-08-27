From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Thu, 27 Aug 2020 06:33:20 +0000
Message-ID: <96191.c681622232@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-681622232
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@koslambrou check work nginx with this nginx configuration:
```
daemon off;
pid /home/user/nginx_test/logs/nginx.pid;
events {
  use epoll;
  worker_connections  128;
}
error_log /home/user/nginx_test/logs/error.log info;
http {
  client_body_temp_path /tmp/nginx_cache_client_body;
  proxy_temp_path /tmp/nginx_cache_proxy;
  fastcgi_temp_path /tmp/nginx_cache_fastcgi;
  uwsgi_temp_path /tmp/nginx_cache_uwsgi;
  scgi_temp_path /tmp/nginx_cache_scgi;

  server {
    listen 0.0.0.0:8080;
    root /home/user/nginx_test;
    access_log /home/user/nginx_test/logs/site_access.log;
    error_log /home/user/nginx_test/logs/site_error.log;
    location / {
      index index.html;
    }
  }
}
```

```
nginx -c /home/user/nginx_test/test.conf -p /home/user/nginx_test
```

```
nginx: [alert] could not open error log file: open() "/var/log/nginx/error.log" failed (2: No such file or directory)
2020/08/27 09:29:28 [notice] 112061#112061: ModSecurity-nginx v1.0.1 (rules loaded inline/local/remote: 0/0/0)
^C%
Time: 0h:01m:48s
```
