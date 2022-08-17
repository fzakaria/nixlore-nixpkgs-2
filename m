From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Wed, 17 Aug 2022 20:44:14 +0000
Message-ID: <186878.rc948398848@nixpkgs.nixlore.dev>
In-Reply-To: <186878.rc946706849@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.rc946706849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r948398848
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libamplsolver/default.nix b/pkgs/development/libraries/science/math/libamplsolver/default.nix
> @@ -9,19 +9,23 @@ stdenv.mkDerivation rec {
> [...]
> +      # Debian provides a patch to build a shared library
> +      (fetchpatch {
> +        url = "https://sources.debian.org/data/main/liba/libamplsolver/0~20190702-2/debian/patches/fix-makefile-shared-lib.patch";
> +        sha256 = "sha256-96qwj3fLugzbsfxguKMce13cUo7XGC4VUE7xKcJs42Y=";
> +      })
> +    ]
> +  else
> +    [ ./libamplsolver-darwin.patch ];

Determining OS from makefiles seems like a [bit of a mess](https://www.techtalk7.com/os-detecting-makefile/). Is there strong reason to do this instead of using the already robust OS detection built into nix?

Engineering our own homegrown omnibus patch that works for both mac and linux seems difficult to make robust (e.g. how will it work for cross-compilation? I have no clue), especially for a non-expert like me, and makes maintenance more difficult since we can't just track the debian patch.
