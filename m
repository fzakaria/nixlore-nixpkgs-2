From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Thu, 01 Jun 2023 19:03:02 +0000
Message-ID: <228752.rc1213561813@nixpkgs.nixlore.dev>
In-Reply-To: <228752.patch.44a331ac331e@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev> <228752.patch.44a331ac331e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#discussion_r1213561813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
> @@ -1,17 +1,31 @@
> [...]
> -stdenv.mkDerivation rec {
> +{ lib, stdenv, fetchFromGitHub, callPackage, jq, cmake, flex, bison, gecode, mpfr, cbc, zlib }:
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "minizinc";
>    version = "2.7.4";
>  
> -  nativeBuildInputs = [ cmake flex bison ];
> +  nativeBuildInputs = [ cmake flex bison gecode mpfr cbc zlib ];

The added packages look like buildInputs
