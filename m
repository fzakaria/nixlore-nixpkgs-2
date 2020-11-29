From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding Darwin support for barcode package
Date: Sun, 29 Nov 2020 13:17:56 +0000
Message-ID: <105060.rc532208690@nixpkgs.nixlore.dev>
In-Reply-To: <105060.rc531188619@nixpkgs.nixlore.dev>
References: <105060@nixpkgs.nixlore.dev> <105060.rc531188619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105060#discussion_r532208690
X-GitHub-Login: veprbl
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

The patch should be sent upstream
