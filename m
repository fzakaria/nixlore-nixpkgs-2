From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Sun, 17 Jul 2022 17:50:21 +0000
Message-ID: <181821.rc922875051@nixpkgs.nixlore.dev>
In-Reply-To: <181821.patch.bff379e9ed90@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.patch.bff379e9ed90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r922875051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +{ lib, stdenv, fetchFromGitHub, boxfort, meson, libcsptr, pkg-config, gettext
> +, cmake, ninja, protobuf, libffi, libgit2, dyncall, nanomsg, nanopb, python3Packages, git }:
>  
> -stdenv.mkDerivation rec {
> -  version = "2.3.3";
> +let
> +  nanopbMalloc = nanopb.override { mallocBuild = true; };
> +in stdenv.mkDerivation rec {

Please move that into top-level.
