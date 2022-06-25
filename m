From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde/plasma: 5.25.0 -> 5.25.1
Date: Sat, 25 Jun 2022 21:22:54 +0000
Message-ID: <178500.rc906725461@nixpkgs.nixlore.dev>
In-Reply-To: <178500.rc906723911@nixpkgs.nixlore.dev>
References: <178500@nixpkgs.nixlore.dev> <178500.rc906723911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178500#discussion_r906725461
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kdevelop/kdev-python.nix b/pkgs/applications/kde/kdevelop/kdev-python.nix
> @@ -1,13 +1,13 @@
> -{ stdenv, lib, fetchurl, cmake, extra-cmake-modules, threadweaver, ktexteditor, kdevelop-unwrapped, python }:
> -
> -stdenv.mkDerivation rec {
> +{ mkDerivation, lib, cmake, extra-cmake-modules
> +, threadweaver, ktexteditor, kdevelop-unwrapped, python39
> +}:
> +let
> +  # FIXME: stick with py39 until

This is not so much about py3.10 itself, but instead about kdev-python not yet having being updated; open MR url right below, just broke the line to avoid it being too long.
