From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: mass-rebuild clean up
Date: Sun, 23 Jul 2023 20:21:36 +0000
Message-ID: <244461.rc1271553259@nixpkgs.nixlore.dev>
In-Reply-To: <244461.rc1271552496@nixpkgs.nixlore.dev>
References: <244461@nixpkgs.nixlore.dev> <244461.rc1271552496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244461#discussion_r1271553259
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -91,6 +89,9 @@ in buildPythonPackage (rec {
>    nativeBuildInputs = [ gfortran cython ];
>    buildInputs = [ blas lapack ];
>  
> +  # Causes `error: argument unused during compilation: '-fno-strict-overflow'` due to `-Werror`.
> +  hardeningDisable = lib.optionals stdenv.cc.isClang [ "strictoverflow" ];

That's more of a discussion for the original PR.  Here I just move the line to simplify the expression.

I would expect that some `-Wno-error` approach would also work.
