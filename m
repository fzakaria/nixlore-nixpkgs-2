From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Sun, 30 Oct 2022 22:22:49 +0000
Message-ID: <198314.rc1008936081@nixpkgs.nixlore.dev>
In-Reply-To: <198314.patch.c09fd120cc05@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.patch.c09fd120cc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1008936081
X-GitHub-Login: SuperSandro2000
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

Please split this line into multiple lines.
