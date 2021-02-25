From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg-provided OpenBLAS seems completely broken
Date: Thu, 25 Feb 2021 08:58:22 +0000
Message-ID: <114056.c785733173@nixpkgs.nixlore.dev>
In-Reply-To: <114056@nixpkgs.nixlore.dev>
References: <114056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114056#issuecomment-785733173
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, it seems the documentation at https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack is wrong/out > of date. It says:

>>    The Nixpkgs attribute is openblas for ILP64 (integer width = 64 bits) and openblasCompat for LP64 (integer width = 32 bits). >> openblasCompat is the default.

The documentation is correct in the sense that `openblasCompat` is the default provider for the `blas` and `lapack` packages. The recommendation is to use `blas` and `lapack` instead of using the `openblas`/`openblasCompat` packages directly as they provide an easy switch mechanism (i.e. if you want to try MKL or some other implementation).
