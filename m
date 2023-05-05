From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 20:29:15 +0000
Message-ID: <230131.rc1186477436@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186215608@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186215608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186477436
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -82,7 +90,17 @@ buildPythonPackage rec {
> [...]
> +    # Consider restoring build-time dependency check later
> +    "--skip-dependency-check"
> +
> +    # Skip sdist
> +    "--wheel"
> +
> +    "-Csetup-args=-Dblas=cblas"
> +    "-Csetup-args=-Dlapack=lapacke"

AFAIU, `blas.override { blasProvider = mkl; }` is somehow a way to expose `mkl_rt` the "single dynamic library", and `libcblas.so` in that derivation is a copy of `libblas.so` from `mkl`? What I do not understand if scipy is expected to link any of MKL statically, and whether the `blas` switching mechanism supports static linkage.

@matthewbauer I see you worked both on `blas` switching, and on blas/lapack in `numpy`. Any hints?
