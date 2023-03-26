From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sun, 26 Mar 2023 14:56:48 +0000
Message-ID: <223085.rc1148573677@nixpkgs.nixlore.dev>
In-Reply-To: <223085.patch.8a289bcc7995@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.patch.8a289bcc7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1148573677
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -240,13 +240,7 @@ let
> [...]
> -      ${optionalString cfg.proxyCache.enable ''
> -        proxy_cache_path /var/cache/nginx keys_zone=${cfg.proxyCache.keysZoneName}:${cfg.proxyCache.keysZoneSize}
> -                                          levels=${cfg.proxyCache.levels}
> -                                          use_temp_path=${if cfg.proxyCache.useTempPath then "on" else "off"}
> -                                          inactive=${cfg.proxyCache.inactive}
> -                                          max_size=${cfg.proxyCache.maxSize};
> -      ''}
> +      ${mkProxyCache}

`mkProxyCache` sounds like a function name, but this is a string here.
Look how `mkLocation` are proper functions.
You should do the same here and call `mkProxyCache something` here.
