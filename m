From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Wed, 17 Aug 2022 12:18:28 +0000
Message-ID: <186878.rc947858746@nixpkgs.nixlore.dev>
In-Reply-To: <186878.rc946706849@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.rc946706849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r947858746
X-GitHub-Login: SuperSandro2000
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

You don't need to know c++ for this, only some conditional make. Should be pretty easy to fix.
