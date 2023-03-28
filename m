From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Tue, 28 Mar 2023 20:10:44 +0000
Message-ID: <223085.rc1151103654@nixpkgs.nixlore.dev>
In-Reply-To: <223085.rc1150641266@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.rc1150641266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1151103654
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -102,6 +102,17 @@ let
>      proxy_set_header        X-Forwarded-Server $host;
>    '';
>  
> +  proxyCachePathConfig = concatStringsSep "\n" (mapAttrsToList (name: proxyCachePath: ''
> +    proxy_cache_path ${concatStringsSep " " [
> +      "/var/cache/nginx/${name}"

Change to `"/var/cache/nginx"` ?
This variant not working:
```
nginx: [emerg] the same path name "/var/cache/nginx" used in /etc/nginx/nginx.conf:32 and in /etc/nginx/nginx.conf:33
```
