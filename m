From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde/plasma: 5.25.0 -> 5.25.1
Date: Sat, 25 Jun 2022 21:02:49 +0000
Message-ID: <178500.rc906723911@nixpkgs.nixlore.dev>
In-Reply-To: <178500.patch.62a4d1276921@nixpkgs.nixlore.dev>
References: <178500@nixpkgs.nixlore.dev> <178500.patch.62a4d1276921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178500#discussion_r906723911
X-GitHub-Login: SuperSandro2000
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

```suggestion
  # FIXME: use python 3.9 until 3.10 has less issues
```
