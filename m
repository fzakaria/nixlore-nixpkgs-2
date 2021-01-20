From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Wed, 20 Jan 2021 20:59:14 +0000
Message-ID: <109035.rc561299574@nixpkgs.nixlore.dev>
In-Reply-To: <109035.rc561253090@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.rc561253090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r561299574
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -6,17 +6,19 @@ let
> [...]
> +    extensions = { enabled, all }:
> +      (with all;
> +        enabled
> +        ++ [ imagick ] # Always enabled
> +        # Optionally enabled depending on caching settings
> +        ++ optional cfg.caching.apcu apcu
> +        ++ optional cfg.caching.redis redis
> +        ++ optional cfg.caching.memached memcached

Thanks for catching! Fixed. And this time, I ran the test before pushing.
