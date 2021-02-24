From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg-provided OpenBLAS seems completely broken
Date: Wed, 24 Feb 2021 23:39:47 +0000
Message-ID: <114056.c785466188@nixpkgs.nixlore.dev>
In-Reply-To: <114056@nixpkgs.nixlore.dev>
References: <114056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114056#issuecomment-785466188
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it seems the documentation at https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack is wrong/out of date. It says:

>The Nixpkgs attribute is openblas for ILP64 (integer width = 64 bits) and openblasCompat for LP64 (integer width = 32 bits). openblasCompat is the default. 

which is not true:
```
  openblas = callPackage ../development/libraries/science/math/openblas { };

  # A version of OpenBLAS using 32-bit integers on all platforms for compatibility with
  # standard BLAS and LAPACK.
  openblasCompat = openblas.override { blas64 = false; };
```

Perhaps 32-bit used to be the default at some point...

For our case, I simply set `openblas.override { blas64 = false; };` and this works for us (I suppose I should just say `openblasCompat`. I think we can close this in favour of #35208.

Thank you for the help.
