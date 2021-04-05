From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 05 Apr 2021 19:31:58 +0000
Message-ID: <115339.rc607284474@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.2e9d9fd5dc77@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.2e9d9fd5dc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r607284474
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -1,24 +1,35 @@
> -{ lib, stdenv, fetchurl, perl, perlPackages, makeWrapper, nettools, java, polyml, z3, rlwrap }:
> +{ lib, stdenv, fetchurl, callPackage, runCommand, coreutils, perl, perlPackages
> +, makeWrapper, nettools, java, polyml, z3, rlwrap, naproche }:

Are `perlPackages` and `makeWrapper` being used?

It doesn't seem that they are needed... `makeWrapper` is added as a dependency but then `makeWrapper`/`wrapProgram` is not called anywhere?
