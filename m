From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tpm2-pytss: add missing pyyaml dependency
Date: Thu, 04 Aug 2022 04:34:17 +0000
Message-ID: <184684.rc937337916@nixpkgs.nixlore.dev>
In-Reply-To: <184684.rc936621124@nixpkgs.nixlore.dev>
References: <184684@nixpkgs.nixlore.dev> <184684.rc936621124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184684#discussion_r937337916
X-GitHub-Login: peterhoeg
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

> pkgconfig should actually contain pkg-config already or are they shelling out? 

No idea what they are doing, but having both makes it work (this was also the case previously).

> Also we don't really need those comments but whatever.

Oh, we absolutely do. If anything we need a lot *more* comments in nixpkgs in general. Whenever anything unusual is done, we should definitely add  a comment.
