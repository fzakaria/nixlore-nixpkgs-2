From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Sun, 30 Oct 2022 22:53:35 +0000
Message-ID: <198314.rc1008940384@nixpkgs.nixlore.dev>
In-Reply-To: <198314.rc1008936081@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.rc1008936081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1008940384
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -192,6 +192,10 @@ let
>  
>        server_tokens ${if cfg.serverTokens then "on" else "off"};
>  
> +      ${optionalString (cfg.proxyCache.enable) ''
> +        proxy_cache_path /var/cache/nginx keys_zone=${cfg.proxyCache.keysZoneName}:${cfg.proxyCache.keysZoneSize} levels=${cfg.proxyCache.levels} use_temp_path=${if cfg.proxyCache.useTempPath then "on" else "off"} ${optionalString (cfg.proxyCache.inactive != null) "inactive=${cfg.proxyCache.inactive}"} ${optionalString (cfg.proxyCache.maxSize != null) "max_size=${cfg.proxyCache.maxSize}"};

If split lines, then in end the nginx configuration will display like this:
```
  proxy_cache_path /var/cache/nginx/proxy_cache levels=1:2
  keys_zone=CACHE:32m max_size=1g inactive=60m;
  proxy_ignore_headers "Set-Cookie";
  server {
    listen 0.0.0.0:80 ;
    listen [::0]:80 ;
```
Difficult to view configuration.
Can't generate this variant:
```
  proxy_cache_path /var/cache/nginx/proxy_cache levels=1:2
                                keys_zone=CACHE:32m max_size=1g inactive=60m;
  proxy_ignore_headers "Set-Cookie";
  server {
    listen 0.0.0.0:80 ;
    listen [::0]:80 ;
```
