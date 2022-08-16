From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Tue, 16 Aug 2022 02:38:15 +0000
Message-ID: <186878.rc946286318@nixpkgs.nixlore.dev>
In-Reply-To: <186878.rc946272299@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.rc946272299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r946286318
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libamplsolver/default.nix b/pkgs/development/libraries/science/math/libamplsolver/default.nix
> @@ -9,19 +9,23 @@ stdenv.mkDerivation rec {
> [...]
>      # Debian provides a patch to build a shared library
>      (fetchpatch {
>        url = "https://sources.debian.org/data/main/liba/libamplsolver/0~20190702-2/debian/patches/fix-makefile-shared-lib.patch";
>        sha256 = "sha256-96qwj3fLugzbsfxguKMce13cUo7XGC4VUE7xKcJs42Y=";
>      })
>    ];
>  
> +  patchesDarwin = [ ./libamplsolver-darwin.patch ];

I wrote it based on the Debian patch. Incantation to generate the dylib is from [here](https://stackoverflow.com/questions/25321911/convert-a-to-dylib-in-mac-osx).
