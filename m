From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell.compiler.ghc*: fix cross-built native GHC
Date: Thu, 17 Aug 2023 03:34:43 +0000
Message-ID: <243619.rc1296639819@nixpkgs.nixlore.dev>
In-Reply-To: <243619.patch.640b562659af@nixpkgs.nixlore.dev>
References: <243619@nixpkgs.nixlore.dev> <243619.patch.640b562659af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243619#discussion_r1296639819
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.7.nix b/pkgs/development/compilers/ghc/8.10.7.nix
> @@ -1,8 +1,8 @@
> -{ lib, stdenv, pkgsBuildTarget, pkgsHostTarget, targetPackages
> +{ lib, stdenv, pkgsBuildHost, pkgsBuildTarget, pkgsHostTarget, targetPackages
>  
>  # build-tools
>  , bootPkgs
> -, autoconf, automake, coreutils, fetchpatch, fetchurl, perl, python3, m4, sphinx
> +, autoreconfHook, autoconf, automake, coreutils, fetchpatch, fetchurl, perl, python3, m4, sphinx

Could you split out "add `autoreconfHook`" as a separate commit?  That's a no-brainer, easy to approve.
