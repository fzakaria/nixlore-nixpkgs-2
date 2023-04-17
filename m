From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 16:14:56 +0000
Message-ID: <225401.rc1168975728@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1168574755@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1168574755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168975728
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +      COMPOSER_DISABLE_NETWORK=1 \
> +      COMPOSER_CACHE_DIR=cache \
> +      composer install \
> +        --apcu-autoloader-prefix=${prefix} \
> +        ${lib.optionalString (noDev == true) "--no-dev"} \
> +        ${lib.optionalString (noScripts == true) "--no-scripts"} \
> +        ${lib.optionalString (noPlugins == true) "--no-plugins"} \

Indeed. Done.
