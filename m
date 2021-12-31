From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging] llvmPackages*.libllvm: drop outputs.patch for llvm-config.patch
Date: Fri, 31 Dec 2021 14:46:46 +0000
Message-ID: <152944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152944
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to gnu-install-dirs.patch llvm-config will return correct results
for --link-shared as well as --link-static even without this patch.

I am currently verifying this using the following script:
```bash
#!/bin/sh

versions=("5" "6" "7" "8" "9" "10" "11" "12" "13") # "git")

flags=(
  "--version"
  "--prefix"
  "--src-root"
  "--obj-root"
  "--bindir"
  "--includedir"
  "--libdir --link-shared"
  "--libdir --link-static"
  "--cmakedir"
  "--cppflags"
  "--cflags"
  "--cxxflags"
  "--ldflags"
  "--system-libs --link-shared"
  "--system-libs --link-static"
  "--libs --link-shared"
  "--libs --link-static"
  "--libnames --link-shared"
  "--libnames --link-static"
  "--libfiles --link-shared"
  "--libfiles --link-static"
  "--components"
  "--targets-built"
  "--host-target"
  "--build-mode"
  "--assertion-mode"
  "--build-system"
  "--has-rtti"
  "--has-global-isel"
  "--shared-mode"
)

outputs=("out" "dev" "lib")

for version in "${versions[@]}"; do
    echo "=== llvmPackages_$version ==="
    llvmConfig="$(nix-build -A llvmPackages_$version.libllvm.dev)/bin/llvm-config"

    transformOutputs=()

    for output in "${outputs[@]}"; do
        transformOutputs+=(
            "-e" "s|$(nix-build -A llvmPackages_$version.libllvm.$output)|$output|g"
        )
    done

    for flag in "${flags[@]}"; do
        "$llvmConfig" $flag | sed "${transformOutputs[@]}"
    done
done
```
Will take some build time, currently checked:

- [x] LLVM 5
- [x] LLVM 6
- [x] LLVM 7
- [x] LLVM 8
- [x] LLVM 9
- [x] LLVM 10
- [x] LLVM 11
- [x] LLVM 12
- [x] LLVM 13
- [ ] LLVM HEAD

###### Motivation for this change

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152944
base-commit: fec8555fb0598f7a177e88fe69061264e5786155
