From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrzip: enable asm on x86 and fix build on darwin
Date: Sat, 20 Nov 2021 00:02:16 +0000
Message-ID: <146662.rc753598968@nixpkgs.nixlore.dev>
In-Reply-To: <146662.rc753594855@nixpkgs.nixlore.dev>
References: <146662@nixpkgs.nixlore.dev> <146662.rc753594855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146662#discussion_r753598968
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lrzip/default.nix b/pkgs/tools/compression/lrzip/default.nix
> @@ -1,17 +1,33 @@
> -{ lib, stdenv, fetchurl, zlib, lzo, bzip2, lz4, nasm, perl }:
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, zlib, lzo, bzip2, lz4, nasm, perl }:
>  
> +let
> +  isx86 = stdenv.isx86_64 || stdenv.isi686;

Thanks. Updated.

There are a few other places with the same pattern:

``` sh
$ rg 'stdenv\.(hostPlatform\.)?isx86_64.*stdenv\.(hostPlatform\.)?isi686'
pkgs/os-specific/linux/firmware/fwupd/default.nix
61:  isx86 = stdenv.isx86_64 || stdenv.isi686;

pkgs/development/libraries/x264/default.nix
40:  nativeBuildInputs = lib.optional (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isi686) nasm;

pkgs/development/libraries/glibc/common.nix
164:    ] ++ lib.optionals (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isi686 || stdenv.hostPlatform.isAarch64) [

pkgs/desktops/gnome/core/gnome-software/default.nix
40:  withFwupd = stdenv.isx86_64 || stdenv.isi686;

pkgs/tools/networking/fastd/default.nix
45:  mesonFlags = lib.optionals (!stdenv.isx86_64 && !stdenv.isi686) [
```
