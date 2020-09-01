From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gts: Fix cross compilation
Date: Tue, 01 Sep 2020 22:21:34 +0000
Message-ID: <96906.rc481464787@nixpkgs.nixlore.dev>
In-Reply-To: <96906.patch.b935375becd5@nixpkgs.nixlore.dev>
References: <96906@nixpkgs.nixlore.dev> <96906.patch.b935375becd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96906#discussion_r481464787
X-GitHub-Login: jtojnar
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

Would not it perhaps be possible to just change the compiler for building the `predicates_init` in the `Makefile.am`? I am not very familiar with automake myself but this looks overly complicated.

cc @matthewbauer @Ericson2314
