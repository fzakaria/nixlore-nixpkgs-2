From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Mon, 11 Jan 2021 21:05:00 +0000
Message-ID: <109035.rc555339088@nixpkgs.nixlore.dev>
In-Reply-To: <109035.rc555223718@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.rc555223718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555339088
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -6,17 +6,13 @@ let
> [...]
> -            apcu redis memcached imagick
> -          ];
> -        extraConfig = phpOptionsStr;
> -      };
> +  phpPackage = pkgs.php74.buildEnv {
> +    extensions = { enabled, all }:
> +      enabled
> +      ++ (with all; [ apcu redis memcached imagick ]) # Necessary for vanilla nextcloud

No. See `nixos/tests/nextcloud/with-mysql-and-memcached.nix`.

> Are apcu, redis, and memcached needed if caching.apcu, caching.redis, and caching.memcached are set to false?

I don't know. And I'd be especially cautious with `apcu` as this is something that's something where people often assume that it's "just available".

Is it really worth making this module even more complex to save the closure footprint of a single php extension though?
