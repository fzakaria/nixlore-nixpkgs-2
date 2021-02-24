From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg-provided OpenBLAS seems completely broken
Date: Wed, 24 Feb 2021 11:55:22 +0000
Message-ID: <114056.c785024599@nixpkgs.nixlore.dev>
In-Reply-To: <114056@nixpkgs.nixlore.dev>
References: <114056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114056#issuecomment-785024599
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is primarily a Fortran issue, which becomes a [packaging issue](https://github.com/NixOS/nixpkgs/issues/35208): Fortran's default integer size is 32 bit (integer4) if not specified otherwise. This can be changed by using  the `-fdefault-integer-8`  compiler switch to select 64 bit. The BLAS/LAPACK and interfaces do not explicitly specify the type of integer, but it is traditionally assumed to be 32 bit (see also ILP64 vs. LP64: https://en.wikipedia.org/wiki/64-bit_computing).
The big problem is that the compiler can can not see what a library expects (and simply crashes at run time if mismatched, as you have noticed).

There are the following options to solve your problem:
- Use `openblasCompat` instead of `openblas` to get a 32 bit interface.
- Use the `-fdefault-integer-8` switch to compile your program together with `openblas`.
- Use the `blas` and `lapack` derivations. They are wrappers pointing to `openblasCompat`. Here you can check to the `isILP64` attributes to make sure you are building against the right version (see also https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack).
