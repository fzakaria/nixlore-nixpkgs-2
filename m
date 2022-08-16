From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Tue, 16 Aug 2022 12:21:24 +0000
Message-ID: <186878.rc946706849@nixpkgs.nixlore.dev>
In-Reply-To: <186878.patch.e3b315699534@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.patch.e3b315699534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r946706849
X-GitHub-Login: aanderse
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

Please leave a quick comment here and I'm happy to merge. Thanks for adding support! :sparkles:
