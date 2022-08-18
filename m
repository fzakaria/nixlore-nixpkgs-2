From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Thu, 18 Aug 2022 21:33:17 +0000
Message-ID: <186878.rc949621125@nixpkgs.nixlore.dev>
In-Reply-To: <186878.rc946706849@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.rc946706849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r949621125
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

> Is there strong reason to do this instead of using the already robust OS detection built into nix?

Yes, those patches will definitely be updated if they no longer apply with an update. Right now the darwin patch will probably be forgotten to be checked.
