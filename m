From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sat, 15 Apr 2023 00:24:09 +0000
Message-ID: <225401.rc1167344436@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1167272041@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1167272041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1167344436
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,138 @@
> [...]
> +    '';
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      COMPOSER_DISABLE_NETWORK=1 \
> +      COMPOSER_CACHE_DIR=cache \
> +      COMPOSER_VENDOR_DIR=${vendorDir} \

True, since we're using `--download-only` this is now no more needed. I removed it.
