From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmsxx: 2020-08-04 -> 2020-12-18
Date: Fri, 05 Feb 2021 16:08:38 +0000
Message-ID: <111976.rc571077799@nixpkgs.nixlore.dev>
In-Reply-To: <111976.rc570862114@nixpkgs.nixlore.dev>
References: <111976@nixpkgs.nixlore.dev> <111976.rc570862114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111976#discussion_r571077799
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3504,9 +3504,9 @@ in {
>  
>    kmapper = callPackage ../development/python-modules/kmapper { };
>  
> -  kmsxx = toPythonModule ((callPackage ../development/libraries/kmsxx {
> -    inherit (pkgs.kmsxx) stdenv;
> -    inherit (pkgs) pkg-config;
> +  kmsxx = toPythonModule ((pkgs.callPackage ../development/libraries/kmsxx {

I checked with `ldd` and in a python shell -- it's importable and doesn't look like there's evidence in ldd of multiple pythons or anything.
