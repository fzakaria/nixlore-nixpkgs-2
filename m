From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:48:32 +0000
Message-ID: <225401.rc1168566709@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.5170504c13f3@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.5170504c13f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168566709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -49,12 +49,17 @@
> [...]
>      inherit lib;
>      inherit (pkgs) stdenv autoreconfHook fetchurl re2c nix-update-script;
>    };
>  
> +  buildPhpProject = import ../build-support/php/build-php.nix {
> +    inherit lib php;
> +    inherit (pkgs) stdenvNoCC writeTextDir git unzip xz makeBinaryWrapper jq;
> +  };

We can't use callPackage here?
