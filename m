From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Wed, 20 Jan 2021 20:15:54 +0000
Message-ID: <109035.rc561253090@nixpkgs.nixlore.dev>
In-Reply-To: <109035.patch.0ff63a3fa6f5@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.patch.0ff63a3fa6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r561253090
X-GitHub-Login: Ma27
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

This doesn't evaluate since `memached` doesn't exist and it's supposed to be `memcached`.

In case you didn't know, you can run the tests on your own `nix-build nixos/tests/nextcloud/basic.nix --option builders '' ` :)
