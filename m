From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/customisation: callPackageWith should abort with errors
Date: Sun, 26 Mar 2023 22:54:38 +0000
Message-ID: <222963.rc1148664734@nixpkgs.nixlore.dev>
In-Reply-To: <222963.rc1148397464@nixpkgs.nixlore.dev>
References: <222963@nixpkgs.nixlore.dev> <222963.rc1148397464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222963#discussion_r1148664734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, stdenv, clang14Stdenv, fetchFromGitHub, openssl, sqlite }:
> +{ lib, stdenv, llvmPackages_14, fetchFromGitHub, openssl, sqlite }:
>  
> -(if stdenv.isDarwin then clang14Stdenv else stdenv).mkDerivation rec {
> +(if stdenv.isDarwin then llvmPackages_14.stdenv else stdenv).mkDerivation rec {

The naming is rather unfortunated here because on linux clang14Stdenv is an alias.
