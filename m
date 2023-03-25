From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: update proxyCache option
Date: Sat, 25 Mar 2023 14:37:30 +0000
Message-ID: <222934.c1483840337@nixpkgs.nixlore.dev>
In-Reply-To: <222934@nixpkgs.nixlore.dev>
References: <222934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222934#issuecomment-1483840337
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > https://noogle.dev/?selected=%22lib.attrsets.filterAttrs%22&term=%22filterAttrs%22 should get you where you want
> 
> Error:
> 
> ```
> error: value is a string while a set was expected
> 
>        at /home/user/nixpkgs/nixos/modules/services/web-servers/nginx/default.nix:415:41:
> 
>           414|
>           415|   enableProxyCache = filterAttrs (n: v: n.enable) cfg.proxyCache;
>              |                                         ^
>           416|
> (use '--show-trace' to show detailed location information)
> ```
> 
> ```diff
> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> index 024ab328bde..e56ab3672dc 100644
> --- a/nixos/modules/services/web-servers/nginx/default.nix
> +++ b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -412,9 +412,11 @@ let
>      }
>    '') (sortProperties (mapAttrsToList (k: v: v // { location = k; }) locations)));
> 
> +  enableProxyCache = filterAttrs (n: v: n.enable) cfg.proxyCache;
> +
>    mkProxyCache = concatStringsSep "\n" (mapAttrsToList (name: proxyCache: ''
>      proxy_cache_path /var/cache/nginx/${name} keys_zone=${proxyCache.keysZoneName}:${proxyCache.keysZoneSize} levels=${proxyCache.levels} use_temp_path=${if proxyCache.useTempPath then "on" else "off"} inactive=${proxyCache.inactive} max_size=${proxyCache.maxSize};
> -  '') cfg.proxyCache);
> +  '') enableProxyCache);
> 
>    mkBasicAuth = name: zone: optionalString (zone.basicAuthFile != null || zone.basicAuth != {}) (let
> ```

`v` is the attribute set, `n` is the key in the attribute set. :)
