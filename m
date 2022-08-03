From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tpm2-pytss: add missing pyyaml dependency
Date: Wed, 03 Aug 2022 12:47:59 +0000
Message-ID: <184684.rc936621124@nixpkgs.nixlore.dev>
In-Reply-To: <184684.patch.5d407ea92875@nixpkgs.nixlore.dev>
References: <184684@nixpkgs.nixlore.dev> <184684.patch.5d407ea92875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184684#discussion_r936621124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
> @@ -27,9 +28,8 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [
>      cffi
> -    pkgconfig
> -    # somehow propagating from pkgconfig does not work
> -    pkg-config
> +    pkgconfig # this is the python module
> +    pkg-config # this is the actual pkg-config tool

pkgconfig should actually contain pkg-config already or are they shelling out? Also we don't really need those comments but whatever.
