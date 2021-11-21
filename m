From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lrzip: enable asm on x86 and fix build on darwin
Date: Sun, 21 Nov 2021 01:52:01 +0000
Message-ID: <146662.rc753735484@nixpkgs.nixlore.dev>
In-Reply-To: <146662.rc753594855@nixpkgs.nixlore.dev>
References: <146662@nixpkgs.nixlore.dev> <146662.rc753594855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146662#discussion_r753735484
X-GitHub-Login: r-burns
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

I opened a PR to hopefully address this here: https://github.com/NixOS/nixpkgs/pull/146829
