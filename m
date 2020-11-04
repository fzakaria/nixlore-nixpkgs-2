From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opam-file-format: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2020 16:46:49 +0000
Message-ID: <102671.c721845636@nixpkgs.nixlore.dev>
In-Reply-To: <102671@nixpkgs.nixlore.dev>
References: <102671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102671#issuecomment-721845636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found while running nixpkgs-review:

```
W: Test 'main' fails: Command '/private/tmp/nix-build-ocaml4.07.1-fileutils-0.5.3.drv-0/ocaml-fileutils-0.5.3/_build/test/test.byte' terminated with error code 1
  E: Failure("Tests had a 100.00% failure rate")
  make: *** [Makefile:36: test] Error 1
builder for '/nix/store/xiydk16nkrwasil1pd9wwd084r3qkys8-ocaml4.10.0-gsl-1.24.3.drv' failed with exit code 1; last 10 log lines:
        ocamlc src/mlgsl_cdf.o
  clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
        ocamlc src/mlgsl_sf.o
  clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
    ocamlmklib src/dllgsl_stubs.so,src/libgsl_stubs.a (exit 2)
  (cd _build/default && /nix/store/mpzmisvbbr54g3f3jg54ag4kx55f77ya-ocaml-4.10.0/bin/ocamlmklib.opt -g -o src/gsl_stubs src/mlgsl_blas.o src/mlgsl_blas_complex.o src/mlgsl_blas_complex_float.o src/mlgsl_blas_float.o src/mlgsl_bspline.o src/mlgsl_cdf.o src/mlgsl_cheb.o src/mlgsl_combi.o src/mlgsl_complex.o src/mlgsl_deriv.o src/mlgsl_eigen.o src/mlgsl_error.o src/mlgsl_fft.o src/mlgsl_fit.o src/mlgsl_fun.o src/mlgsl_histo.o src/mlgsl_ieee.o src/mlgsl_integration.o src/mlgsl_interp.o src/mlgsl_linalg.o src/mlgsl_linalg_complex.o src/mlgsl_math.o src/mlgsl_matrix_complex.o src/mlgsl_matrix_complex_float.o src/mlgsl_matrix_double.o src/mlgsl_matrix_float.o src/mlgsl_min.o src/mlgsl_monte.o src/mlgsl_multifit.o src/mlgsl_multimin.o src/mlgsl_multiroots.o src/mlgsl_odeiv.o src/mlgsl_permut.o src/mlgsl_poly.o src/mlgsl_qrng.o src/mlgsl_randist.o src/mlgsl_rng.o src/mlgsl_roots.o src/mlgsl_sf.o src/mlgsl_sort.o src/mlgsl_stats.o src/mlgsl_sum.o src/mlgsl_vector_double.o src/mlgsl_vector_float.o src/mlgsl_wavelet.o -framework Accelerate -L/nix/store/6v6sy46gvd60rjx52m97b86a374c3irj-gsl-2.6/lib -lgsl -lm)
  ld: warning: passed two min versions (10.12.0, 10.12) for platform macOS. Using 10.12.
  ld: framework not found Accelerate
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```

Not sure which packages caused this error. When building all packages on their own this does not happen.

Edit: gsl is the failing package. Going to open another PR to fix that.
