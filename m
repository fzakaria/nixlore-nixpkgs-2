From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 17:47:13 +0000
Message-ID: <209870.rc1103846987@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093807456@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093807456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103846987
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/external-bootstrap.nix b/pkgs/development/compilers/gcc/common/external-bootstrap.nix
> @@ -0,0 +1,166 @@
> [...]
> +      postPostInstallPhase = lib.optionalString langJit ''
> +        # this is to keep clang happy
> +        mv $out/lib/gcc/${stdenv.targetPlatform.config}/${version}/* $out/lib/gcc/
> +        rmdir $out/lib/gcc/${stdenv.targetPlatform.config}/${version}
> +        rmdir $out/lib/gcc/${stdenv.targetPlatform.config}
> +      '' + lib.optionalString enableLibGccOutput ''
> +        # eliminate false lib->out references
> +        find $lib/lib/ -name \*.so\* -exec patchelf --shrink-rpath {} \; || true

> Which libraries (apart from `libgcc_s.so`) you intend to change here and what paths you are removing?

This turns out to be needed only for `xgcc`, so I have moved it out of `pkgs/development/compilers/gcc` and into an `overrideAttrs` block in the `xgcc` expression: 470485c511674814a5b2a67e00a432b532184754
