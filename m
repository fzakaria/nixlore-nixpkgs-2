From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding Darwin support for barcode package
Date: Sat, 13 Feb 2021 08:58:39 +0000
Message-ID: <105060.rc575642216@nixpkgs.nixlore.dev>
In-Reply-To: <105060.rc531188619@nixpkgs.nixlore.dev>
References: <105060@nixpkgs.nixlore.dev> <105060.rc531188619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105060#discussion_r575642216
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/barcode/default.nix b/pkgs/tools/graphics/barcode/default.nix
> @@ -13,10 +13,12 @@ stdenv.mkDerivation rec {
> [...]
> +    platforms = platforms.unix; # Maybe other non-darwin Unix
>      downloadPage = "https://ftp.gnu.org/gnu/barcode/";
>      updateWalker = true;
>      homepage = "https://www.gnu.org/software/barcode/";
>      license = licenses.gpl3;
>    };
> +  configureFlags = stdenv.lib.optional stdenv.isDarwin "ac_cv_func_calloc_0_nonnull=yes" ;
> +  patches = stdenv.lib.optional stdenv.isDarwin [ ./patches/darwin.patch ];

Please move those two lines (`configureFlags = ...` and `patches = ...`) above the line `meta = ...`. `meta` should be the last argument to `mkDerivation` for readability.
