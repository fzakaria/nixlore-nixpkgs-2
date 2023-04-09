From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Sun, 09 Apr 2023 18:22:26 +0000
Message-ID: <225401.rc1161323441@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.5170504c13f3@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.5170504c13f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1161323441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -49,12 +49,19 @@
> [...]
> -  buildPecl = import ../build-support/build-pecl.nix {
> +  buildPecl = import ../build-support/php/build-pecl.nix {
>      php = php.unwrapped;
>      inherit lib;
>      inherit (pkgs) stdenv autoreconfHook fetchurl re2c nix-update-script;
>    };
>  
> +  buildPHPproject = import ../build-support/php/build-php.nix {

Might be nicer to have `buildComposerVendorDir` or similar helper. Derivation builders are not really composable.
