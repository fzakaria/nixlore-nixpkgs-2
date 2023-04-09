From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: wrapCCWith without overrideCC results in linking the wrong libstdc++
Date: Sun, 09 Apr 2023 20:44:38 +0000
Message-ID: <225493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225493
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The context, copied pretty much as is from [matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$auxh4YKZVXfjz3gr_N9s1335rvy1-79UIxaXrYx7cjI?via=nixos.org&via=matrix.org&via=nixos.dev): `cudaPackages.cuda_nvcc` builds cuda programs, and behind the scenes it uses gcc for that. This is controlled by the `CMAKE_CUDA_HOST_COMPILER` variable.

If we just set `CMAKE_CUDA_HOST_COMPILER` to `cudaPackages.cudatoolkit.cc` (which currently [equals](https://github.com/NixOS/nixpkgs/blob/18111d5d7e16f154eda71f47c16415bc5093a698/pkgs/development/compilers/cudatoolkit/stdenv.nix#L7) `wrapCCWith {  cc = gcc11Stdenv.cc.cc; libcxx = gcc12Stdenv.cc.cc.lib; }`), the build ends up still linking gcc11's libstdc++, which is explicitly not [what we're trying to do](https://github.com/NixOS/nixpkgs/pull/223664), and [results in broken builds](https://github.com/NixOS/nixpkgs/issues/220341)

If we make a `customStdenv = overrideCC stdenv (wrapCCWith ( ... })` (currently, [`cudaPackages.backendStdenv`](https://github.com/NixOS/nixpkgs/blob/18111d5d7e16f154eda71f47c16415bc5093a698/pkgs/development/compilers/cudatoolkit/stdenv.nix#L7), to be renamed into `cudaStdenv`) and use its `mkDerivation` to build the cuda program, it correctly links gcc12's libstdc++.

This is unexpected, because the actual host compiler (e.g. used for .cc and .cpp files) in the derivation is still gcc12. Gcc11  is only visible to the build through the aforementioned `CMAKE_CUDA_HOST_COMPILER` and it is wrapped anyway

### Steps To Reproduce

- Unsuccessful usage of `wrapCCWith ...`
  - Logs: https://github.com/SomeoneSerge/nix-findcudatoolkit-cmake/actions/runs/4652383894/jobs/8232564012 (the error means that we've linked gcc11's libstdc++, you can verify this by removing `cppzmq` from `target_link_libraries` and observing the output of `ldd` in the logs)
  - Expression: https://github.com/SomeoneSerge/nix-findcudatoolkit-cmake/blob/3eebed75174fb4e81c9d59a447ed6c4843cc83bf/use-cudatoolkit-root.nix (called with default arguments, i.e. `stdenv = pkgs.stdenv`)
- Successful usage of `overrideCC (wrapCCWith ...)`
  - https://github.com/SomeoneSerge/nix-findcudatoolkit-cmake/actions/runs/4652383894/jobs/8232564130
  - Expression: https://github.com/SomeoneSerge/nix-findcudatoolkit-cmake/blob/3eebed75174fb4e81c9d59a447ed6c4843cc83bf/use-cudatoolkit-root.nix (same, but [called with `stdenv = overrideCC (wrapCCWith ...)`](https://github.com/SomeoneSerge/nix-findcudatoolkit-cmake/blob/3eebed75174fb4e81c9d59a447ed6c4843cc83bf/flake.nix#L19))

Another version of the same example: https://gist.github.com/SomeoneSerge/cc47a75885f8b9ea267456675e115cfe#file-vanilla-log-L59

### Expected behavior

Both builds link gcc12's libstdc++ and succeed

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

`wrapCCWith` practically just adds the chosen libstdc++ into `propagatedBuildInput`, and we maybe [abuse](https://github.com/NixOS/nixpkgs/blob/18111d5d7e16f154eda71f47c16415bc5093a698/pkgs/development/compilers/cudatoolkit/stdenv.nix#L10) the function

### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225493
