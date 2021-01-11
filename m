From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Mon, 11 Jan 2021 21:20:24 +0000
Message-ID: <109035.rc555346796@nixpkgs.nixlore.dev>
In-Reply-To: <109035.rc555223718@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.rc555223718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555346796
X-GitHub-Login: turion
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

> No. See nixos/tests/nextcloud/with-mysql-and-memcached.nix.

What do you mean? That test manually sets up memcached.

> Is it really worth making this module even more complex to save the closure footprint of a single php extension though?

I don't know. Does the PHP extension for redis pull in redis-the-service/package as an additional dependency? Then it would be worth making it configurable. If it's just a few small PHP files, then I agree with @aanderse that the options should be removed, and the documentation adjusted that these extensions can always be assumed to be available.
