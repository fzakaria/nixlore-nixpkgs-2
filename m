From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: serve the status page on localhost servers
Date: Sun, 09 Jul 2023 22:16:51 +0000
Message-ID: <228669.c1627841132@nixpkgs.nixlore.dev>
In-Reply-To: <228669@nixpkgs.nixlore.dev>
References: <228669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228669#issuecomment-1627841132
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @sandydoo , so I just finished debugging my proxy setup and it led me to this PR :sweat_smile:.
When `statusPage = true;`, the requests addressed to `localhost` will never reach the vhosts as generated statusPage config takes precedence.
```
curl http://localhost/somelocation

<html>
<head><title>404 Not Found</title></head>
<body>
<center><h1>404 Not Found</h1></center>
<hr><center>nginx</center>
</body>
</html>
```
sample config:
```
 statusPage = true;
 virtualHosts."test1" = {
      serverAliases = ["test2" "localhost" ];
        locations."/somelocation/" = {
          proxyPass = "http://localhost:3456/";
        };
      };
```
will translate into:
```
server {
		listen 80;
		server_name localhost;
		location /nginx_status {
			stub_status on;
			access_log off;
			allow 127.0.0.1;
			deny all;
		}
	}
	server {
		listen 0.0.0.0:443 http2 ssl ;
		listen 0.0.0.0:80 ;
                server_name test1 test2 localhost;
		location /somelocation {
			proxy_pass http://localhost:3456/;
		}

```
 Is there a workaround / solution for using `localhost` with vhosts? If not I guess it would be better to revert this PR and/or address the fix in a new way as this could potentially break stuff :thinking:.
