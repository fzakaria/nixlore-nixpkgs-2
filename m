From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.dlib: pass cmake flags through CMAKE_ARGS
Date: Sun, 13 Dec 2026 05:30:23 +0000
Message-ID: <601698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601698
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 352bd28c5370 (#554373) the package builds with `pyproject = true`.  The `preConfigure` loop fills `setupPyBuildFlags`, which only setuptools-build-hook reads, so no `cmakeFlags` of `dlib` reach `setup.py`; its `$cmakeFlags` also expands to the first element only under `__structuredAttrs`.  dlib 20.0.1 `setup.py` forwards only `DLIB_*` environment variables to CMake, and rejects `--set` on the command line (`error: option --set not recognized`).

What is lost: `BUILD_SHARED_LIBS`, `USE_SSE4_INSTRUCTIONS`, `USE_AVX_INSTRUCTIONS`, `DLIB_USE_CUDA`, `DLIB_USE_CUDA_COMPUTE_CAPABILITIES` and, on Darwin, `USE_NEON_INSTRUCTIONS`.  dlib's host probe then enables SSE4 and AVX whenever the build machine supports them, regardless of `avxSupport` and `sse4Support`, and with `cudaSupport = true` CUDA is not passed to CMake.

This makes `setup.py` append the whitespace-separated `CMAKE_ARGS` environment variable to its CMake arguments, sets `env.CMAKE_ARGS = toString dlib.cmakeFlags`, and drops the `preConfigure` loop and the unused `cmakeFlags` inherit.  dlib 20.1 `setup.py` (#588406) has the same `cmake_args += cmake_extra_options` line.

Before (x86_64-linux, local build stopped after CMake configure):
```
Invoking CMake setup: 'cmake ... -DDLIB_USE_FFMPEG=OFF -DPYTHON_EXECUTABLE=... -DCMAKE_BUILD_TYPE=Release'
-- AVX instructions can be executed by the host processor.
-- Enabling AVX instructions
```
After:
```
Invoking CMake setup: 'cmake ... -DBUILD_SHARED_LIBS:BOOL=TRUE -DUSE_SSE4_INSTRUCTIONS:BOOL=FALSE -DUSE_AVX_INSTRUCTIONS:BOOL=FALSE -DDLIB_USE_CUDA:BOOL=FALSE -DCMAKE_BUILD_TYPE=Release'
```
with no `Enabling AVX instructions` line.  The full compile and the tests were not run.  Rebuilds `python3Packages.dlib`, `python3Packages.face-recognition` and `howdy`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601698
base-commit: fe1c6978ce8254928e8a75a4d841f55c07a3e1db
