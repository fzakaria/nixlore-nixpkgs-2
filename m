From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix libglibutil, libgbinder and gbinder-python cross-compilation
Date: Tue, 07 Mar 2023 17:00:07 +0000
Message-ID: <218881.rc1128223270@nixpkgs.nixlore.dev>
In-Reply-To: <218881.patch.19c3fb47f1fb@nixpkgs.nixlore.dev>
References: <218881@nixpkgs.nixlore.dev> <218881.patch.19c3fb47f1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218881#discussion_r1128223270
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgbinder/default.nix b/pkgs/development/libraries/libgbinder/default.nix
> @@ -22,6 +22,11 @@ stdenv.mkDerivation rec {
>      libglibutil
>    ];
>  
> +  patchPhase = ''
> +    # Fix pkg-config and ranlib names for cross-compilation
> +    sed -i -e "s/pkg-config/$PKG_CONFIG/g" -e "s/ranlib/$RANLIB/g" Makefile

Actually I was thinking should I use `substituteInPlace` instead of calling `sed` in these replacements
