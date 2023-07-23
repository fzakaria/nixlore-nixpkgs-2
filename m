From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: mass-rebuild clean up
Date: Sun, 23 Jul 2023 20:14:49 +0000
Message-ID: <244461.rc1271552496@nixpkgs.nixlore.dev>
In-Reply-To: <244461.patch.f94d2b74f6c1@nixpkgs.nixlore.dev>
References: <244461@nixpkgs.nixlore.dev> <244461.patch.f94d2b74f6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244461#discussion_r1271552496
X-GitHub-Login: SuperSandro2000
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

We can't set the warn-error flag from here https://github.com/numpy/numpy/blob/0aaa5d397f86d5b4aef9c83053f65296a790e501/numpy/distutils/command/build.py#L17 somehow?
