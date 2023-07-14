From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test.cross.sanity: init
Date: Fri, 14 Jul 2023 07:36:11 +0000
Message-ID: <243321.rc1263405791@nixpkgs.nixlore.dev>
In-Reply-To: <243321.patch.fb26d16e99a2@nixpkgs.nixlore.dev>
References: <243321@nixpkgs.nixlore.dev> <243321.patch.fb26d16e99a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243321#discussion_r1263405791
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -107,7 +107,43 @@ let
> [...]
> +    #pkgs.pkgsCross.gnu64.bash # https://github.com/NixOS/nixpkgs/issues/243164
> +    pkgs.gcc_multi.cc
> +    pkgs.pkgsMusl.stdenv
> +    pkgs.pkgsLLVM.stdenv
> +    pkgs.pkgsStatic.bash
> +    pkgs.pkgsCross.arm-embedded.stdenv
> +    pkgs.pkgsCross.aarch64-multiplatform.pkgsBuildTarget.gcc
> +    #pkgs.pkgsCross.powernv.pkgsBuildTarget.gcc

I think I know how to fix this, but I want to make sure I don't break native builds in doing so.  My PowerPC hardware is offline until Monday, so for now I've just disabled `pkgs.pkgsCross.powernv.pkgsBuildTarget.gcc`.
