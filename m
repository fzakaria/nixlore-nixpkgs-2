From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: enable cross-compilation
Date: Fri, 09 Dec 2022 09:22:55 +0000
Message-ID: <205199.rc1044246886@nixpkgs.nixlore.dev>
In-Reply-To: <205199@nixpkgs.nixlore.dev>
References: <205199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205199#discussion_r1044246886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/liblapack/default.nix b/pkgs/development/libraries/science/math/liblapack/default.nix
> @@ -30,7 +30,11 @@ stdenv.mkDerivation rec {
> [...]
>      "-DBUILD_TESTING=ON"
>    ] ++ lib.optional shared "-DBUILD_SHARED_LIBS=ON"
> -    ++ lib.optional blas64 "-DBUILD_INDEX64=ON";
> +    ++ lib.optional blas64 "-DBUILD_INDEX64=ON"
> +    # Tries to run host platform binaries during the build
> +    # Will likely be disabled by default in 3.12, see:
> +    # https://github.com/Reference-LAPACK/lapack/issues/757
> +    ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "-DTEST_FORTRAN_COMPILER=OFF";

```suggestion
    ++ lib.optional (stdenv.buildPlatform.canExecute stdenv.hostPlatform) "-DTEST_FORTRAN_COMPILER=OFF";
```
