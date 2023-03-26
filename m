From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sun, 26 Mar 2023 14:57:37 +0000
Message-ID: <223085.rc1148573812@nixpkgs.nixlore.dev>
In-Reply-To: <223085.patch.8a289bcc7995@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.patch.8a289bcc7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1148573812
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -434,13 +429,18 @@ let
> [...]
>        ${user}:{PLAIN}${password}
>      '') authDef)
>    );
>  
>    mkCertOwnershipAssertion = import ../../../security/acme/mk-cert-ownership-assertion.nix;
> +
> +  mkProxyCache = concatStringsSep "\n" (mapAttrsToList (name: proxyCache: ''
> +    proxy_cache_path /var/cache/nginx/${name} keys_zone=${proxyCache.keysZoneName}:${proxyCache.keysZoneSize} levels=${proxyCache.levels} use_temp_path=${if proxyCache.useTempPath then "on" else "off"} inactive=${proxyCache.inactive} max_size=${proxyCache.maxSize};

Can you format the parameter on multiple lines so that they are readable?
Also, please format the function calls (`filterAttrs` `mapAttrsToList`, etc.) so we can read them.
