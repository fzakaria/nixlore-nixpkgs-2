From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openvr: mark as broken on Darwin
Date: Tue, 09 May 2023 16:15:35 +0000
Message-ID: <230903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230903
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
This adds CoreFoundation and AppKit as build inputs in an attempt to fix Darwin builds. From my limited testing this doesn't seem to be enough, as the compilation will still fail with the following error:
```
[ 11%] Building CXX object src/CMakeFiles/openvr_api.dir/vrcore/dirtools_public.cpp.o
[ 22%] Building CXX object src/CMakeFiles/openvr_api.dir/vrcore/pathtools_public.cpp.o
[ 44%] Building CXX object src/CMakeFiles/openvr_api.dir/vrcore/envvartools_public.cpp.o
[ 44%] Building CXX object src/CMakeFiles/openvr_api.dir/openvr_api_public.cpp.o
[ 55%] Building CXX object src/CMakeFiles/openvr_api.dir/vrcore/hmderrors_public.cpp.o
[ 66%] Building CXX object src/CMakeFiles/openvr_api.dir/vrcore/sharedlibtools_public.cpp.o
[ 77%] Building CXX object src/CMakeFiles/openvr_api.dir/vrcore/strtools_public.cpp.o
[ 88%] Building CXX object src/CMakeFiles/openvr_api.dir/vrcore/vrpathregistry_public.cpp.o
[100%] Linking CXX shared library /tmp/nix-build-openvr-1.23.8.drv-0/source/bin/osx64/libopenvr_api.dylib
fatal error: /nix/store/qm48dbbhmqk70hm35s9hzbmgvwd6slvs-cctools-binutils-darwin-973.0.1/bin/lipo: /private/tmp/nix-build-openvr-1.23.8.drv-0/-d51d9b.out and /private/tmp/nix-build-openvr-1.23.8.drv-0/-429727.out have the same architectures (x86_64) and can't be in the same fat output file
clang-11: error: lipo command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/CMakeFiles/openvr_api.dir/build.make:209: /tmp/nix-build-openvr-1.23.8.drv-0/source/bin/osx64/libopenvr_api.dylib] Error 1
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230903
base-commit: b8fc9f3faf40438fecf0f9a4005e9d773fe92e5c
