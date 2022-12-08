From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Thu, 08 Dec 2022 12:42:17 +0000
Message-ID: <198314.rc1043310803@nixpkgs.nixlore.dev>
In-Reply-To: <198314.rc1008936042@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.rc1008936042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1043310803
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -79,11 +79,11 @@ stdenv.mkDerivation {
> [...]
> -    "--http-fastcgi-temp-path=/var/cache/nginx/fastcgi"
> -    "--http-uwsgi-temp-path=/var/cache/nginx/uwsgi"
> -    "--http-scgi-temp-path=/var/cache/nginx/scgi"
> +    "--http-client-body-temp-path=/tmp/nginx_client_body"
> +    "--http-proxy-temp-path=/tmp/nginx_proxy"
> +    "--http-fastcgi-temp-path=/tmp/nginx_fastcgi"
> +    "--http-uwsgi-temp-path=/tmp/nginx_uwsgi"
> +    "--http-scgi-temp-path=/tmp/nginx_scgi"

This change breaks my workflow™
I'm serving temporary files from `/tmp/data` and have `systemd.services.nginx.serviceConfig.PrivateTmp = mkForce false;` to make this work. After this change nginx fails to start:
```
Dec 06 12:37:03 nixos nginx-pre-start[2881]: nginx: the configuration file /etc/nginx/nginx.conf syntax is ok
Dec 06 12:37:03 nixos nginx-pre-start[2881]: nginx: [emerg] mkdir() "/tmp/nginx_client_body" failed (30: Read-only file system)
Dec 06 12:37:03 nixos nginx-pre-start[2881]: nginx: configuration file /etc/nginx/nginx.conf test failed
Dec 06 12:37:03 nixos systemd[1]: nginx.service: Control process exited, code=exited, status=1/FAILURE
```
