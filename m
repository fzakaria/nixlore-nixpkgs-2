From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Fri, 14 Apr 2023 21:33:40 +0000
Message-ID: <225401.rc1167289115@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1167272041@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1167272041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1167289115
X-GitHub-Login: jtojnar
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

But it does not look to me like we depend on it not being changed.
