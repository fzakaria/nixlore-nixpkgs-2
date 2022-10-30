From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Sun, 30 Oct 2022 22:57:05 +0000
Message-ID: <198314.rc1008940877@nixpkgs.nixlore.dev>
In-Reply-To: <198314.rc1008935774@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.rc1008935774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1008940877
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -689,6 +693,71 @@ in
> [...]
> +
> +            levels = mkOption {
> +              type = types.str;
> +              default = "1:2";
> +              example = "1:2:2";
> +              description = lib.mdDoc ''
> +                The levels parameter defines hierarchy levels of a cache: from 1 to 3,
> +                each level accepts values 1 or 2.

Description taken from here - http://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_cache_path
```
Sets the path and other parameters of a cache. Cache data are stored in files. The file name in a cache is a result of applying the MD5 function to the [cache key](http://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_cache_key). The levels parameter defines hierarchy levels of a cache: from 1 to 3, each level accepts values 1 or 2. For example, in the following configuration
```
