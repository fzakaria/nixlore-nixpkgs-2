From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: importing numpy fails because libblas.dylib cannot be found
Date: Tue, 31 Aug 2021 01:52:39 +0000
Message-ID: <136256.c908832032@nixpkgs.nixlore.dev>
In-Reply-To: <136256@nixpkgs.nixlore.dev>
References: <136256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136256#issuecomment-908832032
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a `blas` problem. The _install name_ of the `libblas` library is not set to an absolute path, which should be the reason the loader cannot load it.

https://github.com/NixOS/nixpkgs/blob/977ac07fed14848c0dcbf0e17da1f5ea2778d600/pkgs/build-support/alternatives/blas/default.nix#L86

So the NumPy libraries are linked to a library that cannot be loaded:

```
$ fd -e so -x sh -c "if otool -L {} | grep -q blas; then otool -L {}; fi" /nix/store/g3csla2ac9pvsadsvrpwh5gywpfki88x-python3.9-numpy-1.20.3
linalg/lapack_lite.cpython-39-darwin.so:
        /nix/store/cz8k0g9c87i5600lz8mhb2xalx54z06h-openblas-0.3.15/lib/libopenblas.0.dylib (compatibility version 0.0.0, current version 0.0.0)
        libblas.dylib (compatibility version 0.0.0, current version 0.0.0)
        libcblas.dylib (compatibility version 0.0.0, current version 0.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
linalg/_umath_linalg.cpython-39-darwin.so:
        /nix/store/cz8k0g9c87i5600lz8mhb2xalx54z06h-openblas-0.3.15/lib/libopenblas.0.dylib (compatibility version 0.0.0, current version 0.0.0)
        libblas.dylib (compatibility version 0.0.0, current version 0.0.0)
        libcblas.dylib (compatibility version 0.0.0, current version 0.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
core/_multiarray_umath.cpython-39-darwin.so:
        /nix/store/cz8k0g9c87i5600lz8mhb2xalx54z06h-openblas-0.3.15/lib/libopenblas.0.dylib (compatibility version 0.0.0, current version 0.0.0)
        libblas.dylib (compatibility version 0.0.0, current version 0.0.0)
        libcblas.dylib (compatibility version 0.0.0, current version 0.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```
