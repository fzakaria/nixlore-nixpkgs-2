From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gnatboot: 4.1 -> 11.2.0-4
Date: Sat, 09 Jul 2022 20:31:57 +0000
Message-ID: <177579.rc917305977@nixpkgs.nixlore.dev>
In-Reply-To: <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev> <177579.patch.4b29b4965423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579#discussion_r917305977
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
> @@ -1,55 +1,106 @@
> [...]
> +{ stdenv, lib, autoPatchelfHook, fetchzip, lzma, ncurses5, readline, gmp, mpfr
> +, expat, libipt, zlib, dejagnu, sourceHighlight, python3, elfutils, guile, glibc
> +}:
>  
> -  installPhase = ''
> -    mkdir -p $out
> -    cp -R * $out
> +stdenv.mkDerivation rec {

Maybe this should have an assert for the platform?
