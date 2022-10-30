From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Sun, 30 Oct 2022 22:22:28 +0000
Message-ID: <198314.rc1008936042@nixpkgs.nixlore.dev>
In-Reply-To: <198314.patch.544c526393f1@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.patch.544c526393f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1008936042
X-GitHub-Login: SuperSandro2000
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

Is this path sandboxed in our systemd unit?
