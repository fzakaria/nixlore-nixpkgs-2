From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gts: Fix cross compilation
Date: Wed, 02 Sep 2020 15:06:27 +0000
Message-ID: <96906.rc482144794@nixpkgs.nixlore.dev>
In-Reply-To: <96906.rc481464787@nixpkgs.nixlore.dev>
References: <96906@nixpkgs.nixlore.dev> <96906.rc481464787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96906#discussion_r482144794
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gts/default.nix b/pkgs/development/libraries/gts/default.nix
> @@ -1,34 +1,65 @@
> [...]
> +      maintainers = [ stdenv.lib.maintainers.viric ];
> +      platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
> +    };
>    };
> -}
> +
> +  bootstrap = stdenv.mkDerivation (drv { pname = "${name}-bootstrap"; } // stdenv.lib.optionalAttrs (cross) {
> +    configureFlags = [ "CC=${buildPackages.stdenv.cc}/bin/cc" ];

Pushed a simplified approach.
