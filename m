From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: .pc files should not contain /usr paths
Date: Fri, 21 Apr 2023 01:25:34 +0000
Message-ID: <224119.c1517128096@nixpkgs.nixlore.dev>
In-Reply-To: <224119@nixpkgs.nixlore.dev>
References: <224119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224119#issuecomment-1517128096
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dooygoy hi, and thank you for taking interest in this issue! In the hindsight, I see I didn't include all of the inputs in the description, sorry about that. I also should warn you in advance that although I added the good-first-bug label, merging a PR to close this issue might take a little time and a bit of experimenting. The individual steps should be very simple though!

I won't assume how familiar you are with nixpkgs, so I'll include details that may possibly be (probably are) redundant.

A note on impact: hypothetically, we could just delete the pkg-config files, because most of our downstream packages seem to be using cmake, meson, or bazel for builds, and they either rely on proper mechanisms like `FindCUDAToolkit.cmake` to discover CUDA, or they hard-code paths like `/opt/something/cuda`. However, the upstream keeps publishing the `.pc` files, so some people we don't see may be relying on them, so it's reasonable for us to keep them, as long as making them correct isn't too much of a burden. I think we should.

Also, do not worry if you decide to spend your time elsewhere: I think it's good to have these notes written up anyway

You guessed right, most of our CUDA-related expressions live in [pkgs/development/compilers/cudatoolkit](https://github.com/NixOS/nixpkgs/tree/0a0f9e92de0adb1a225177451a41bc4f8901f335/pkgs/development/compilers/cudatoolkit), and the actual `cudaPackages.cuda_cudart` package (and all other cudatoolkit components from recent releases) is built from [build-cuda-redist-package.nix](https://github.com/NixOS/nixpkgs/blob/0a0f9e92de0adb1a225177451a41bc4f8901f335/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix), which you also have already found[^1]. The expression in `build-cuda-redist-package.nix` is re-used for every CUDA package, and the actual hashes (package names, URLs, hashes) come from [JSON files](https://github.com/NixOS/nixpkgs/blob/0a0f9e92de0adb1a225177451a41bc4f8901f335/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.7.0.json#L32) published by nvidia along with cudatoolkit. It should be sufficient that we edit `build-cuda-redist-package.nix` appropriately

- [ ] It might be sufficient that we simply patch the existing `.pc` files to replace `/usr/local/cuda-XX.Y` with `$out`. This can be done in the `installPhase` before `runHook postInstall`. I imagine we could start by just trying `sed`, e.g. `sed -i 's|^cudaroot=.*$|cudaroot=${placeholder "out"}|' $out/pkg-config/*.pc`.
- [ ] While we're at it, we [probably should](https://nixos.org/manual/nixpkgs/unstable/#pkg-config-writing-packages) start using the [validatePkgConfig](https://github.com/NixOS/nixpkgs/blob/7367fb6ee708aceadbbfe6df674ed141948149c4/pkgs/build-support/setup-hooks/validate-pkg-config.sh) and [testMetaPkgConfig](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/testers/testMetaPkgConfig/tester.nix) hooks: in `build-cuda-redist-package.nix` we'd need to append `validatePkgConfig` to the `nativeBuildInputs` list. We'll take `validatePkgConfig` as an argument: you add it after `autoAddOpenGLRunpathHook` at the top of the file, and it should get auto-wired from there. The hook itself is defined in [`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/3c4d1ef08a9b23a5467bb46d5aa1922f2d9628dc/pkgs/top-level/all-packages.nix#L1219).
  - [ ] The `testMetaPkgConfig` is more useful: we can expose "test derivations" that verify availability of specific pkg-config targets e.g. as `cudaPackages.cuda_cudart.tests.pkg-config`, and we can configure our CI to run these tests. However, `testMetaPkgConfig` is also a little more complicated. We'd need to populate the `pkgConfigModules` list in `meta`, cf. the [example](https://nixos.org/manual/nixpkgs/unstable/#pkg-config-writing-packages). E.g. `cuda_cudart` includes a `pkg-config/cuda-11.7.pc` file that defines a `Name: cuda` target, so it would go in the list as `meta.pkgConfigModules = [ "cuda" ];`. However, different cuda components define different pkg-config targets and under different file names: e.g. `cuda_nvrtc` includes a `pkg-config/nvrtc-11.7.pc` with `Name: nvrtc`, and `cudaPackages.libcublas` contains `pkg-config/cublas-11.7.pc` with `Name: cublas`. I think we'd have write these out by hand, and it would also cumbersome to do that in `build-cuda-redist-package.nix` (we want to keep that generic expression simple). For per-package modifications we have the [`overrides.nix`](https://github.com/NixOS/nixpkgs/blob/3c4d1ef08a9b23a5467bb46d5aa1922f2d9628dc/pkgs/development/compilers/cudatoolkit/redist/overrides.nix#L114) file. But we can chat about this one in details later, and there's enough stuff to do before we touch `testMetaPkgConfig`
- [ ] Some packages do not ship any `.pc` files, e.g. `cuda_nvcc` doesn't seem to. We don't want to break them with our hooks
- [ ] You can also test the `.pc` files manually by entering a nix-shell such as `mkShell { packages = [ pkg-config ]; buildInputs = with cudaPackages; [ cuda_cudart cuda_nvrtc cuda_nvtx libcublas libcufft ]; }` and running `pkg-config --list-all`, `pkg-config --cflags --libs cuda cudart nvrtc ...`
- [ ] We'd want to verify that the configured flags actually are correct in the sense that we can use them to build a cuda program. Ideally we'd find a package that uses `pkg-config` to discover cuda, although, as I mentioned, people mostly use CMake (amen!)
- [ ] Eventually we'd run a [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review/) on the PR to verify we haven't broken any builds

This should be enough to get started

[^1]: By the way, there's a quick way to locate the expression for a package: `nix edit nixpkgs#cudaPackages.cuda_cudart` opens `build-cuda-redist-package.nix` in your editor.
