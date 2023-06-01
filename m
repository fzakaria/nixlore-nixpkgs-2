From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Thu, 01 Jun 2023 12:13:14 +0000
Message-ID: <228752.rc1213059235@nixpkgs.nixlore.dev>
In-Reply-To: <228752.patch.44a331ac331e@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev> <228752.patch.44a331ac331e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#discussion_r1213059235
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
> @@ -1,9 +1,9 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, flex, bison }:
> +{ lib, stdenv, fetchFromGitHub, callPackage, cmake, flex, bison, gecode, mpfr, cbc, zlib }:
>  stdenv.mkDerivation rec {

Since this file gets edited, I think it would be a good opportunity to use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Feel free to come back to me if you need further help.

Cheers.
