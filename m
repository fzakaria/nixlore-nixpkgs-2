From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing `libnvJitLink.so.12` for `libcusparse`
Date: Wed, 26 Jul 2023 11:00:44 +0000
Message-ID: <245519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245519
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is about an issue raised during my attempt to solve the CUDALink problem our Mathematica package has been having. So I was trying to upgrade to `cudaPackages_12`, and while preparing the CUDA environment, I got this error:

```
error: builder for '/nix/store/6dxhhqkc0f533imn2kid75l3a9yrmzxl-libcusparse-12.0.1.140.drv' failed with exit code 1;
       last 10 log lines:
       >     libnvJitLink.so.12 -> not found!
       > setting RPATH to: $ORIGIN
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libnvJitLink.so.12 wanted by /nix/store/g980kynqblwjc9iyljp3c4diy776cs8f-libcusparse-12.0.1.140/lib/libcusparse.so.12.0.1.140
       > error: auto-patchelf could not satisfy dependency libnvJitLink.so.12 wanted by /nix/store/g980kynqblwjc9iyljp3c4diy776cs8f-libcusparse-12.0.1.140/lib/stubs/libcusparse.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/qqfn6c8jv0p90vg91z9b0axmqcxya9l1-stdenv-linux/setup: line 87: pop_var_context: head of shell_variables not a function context
       > /nix/store/qqfn6c8jv0p90vg91z9b0axmqcxya9l1-stdenv-linux/setup: line 1459: pop_var_context: head of shell_variables not a function context
       > /nix/store/qqfn6c8jv0p90vg91z9b0axmqcxya9l1-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/6dxhhqkc0f533imn2kid75l3a9yrmzxl-libcusparse-12.0.1.140.drv'.
error: 1 dependencies of derivation '/nix/store/wsl89apv5dwwmnbf87a1hgv2i6i4zias-mathematica-cuda-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/va8fki5rw73dmxyfjpk7fx8f8x8l55gq-mathematica-cuda-13.3.0.drv' failed to build
```

Seeing [libnvjitlink](https://github.com/NixOS/nixpkgs/blob/c9cf0708f00fbe553319258e48ca89ff9a413703/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_12.0.1.json#L902) exists for CUDA 12, I [added it to the definition of `cudaEnv` here](https://github.com/herberteuler/nixpkgs/blob/87fdcde8291d4cdde8b0f1f68f7734a57426266a/pkgs/applications/science/math/mathematica/generic.nix#L58) but the error persisted.

I searched for `libnvjitlink` and found this related [build log](https://gist.github.com/ConnorBaker/1065033fe0d45f9f30f11a25501f4520) from [an earlier PR](https://github.com/NixOS/nixpkgs/pull/240457).

What is the resolution of this issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245519
