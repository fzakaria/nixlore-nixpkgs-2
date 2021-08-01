From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] WIP: GCC with separated runtime libraries
Date: Sun, 01 Aug 2021 18:21:11 +0000
Message-ID: <132343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132343
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Opening bare bones PR to collaborate on #132340
cc @Ericson2314 @sternenseemann

###### Things done

All cross compilation from `x86_64-unknown-linux-{gnu,musl}`. Plug in the config in `--crossSystem "{ config = \"$config\"; useGccNg = true; }"`

- [x] `buildPackages.gccNgPackages.gcc-unwrapped`
  - [x] draft package committed
  - [x] `aarch64-unknown-linux-gnu`
  - [x] `aarch64-unknown-linux-musl`
- [x] `gccNgPackages.libgcc`
  - [x] draft package committed
  - [x] `aarch64-unknown-linux-gnu`
  - [x] `aarch64-unknown-linux-musl`
- [x] `libcCross`
  - [x] draft package committed
  - [ ] `aarch64-unknown-linux-gnu`
  - [x] `aarch64-unknown-linux-musl`
- [ ] `gccNgPackages.libatomic`
  - [x] draft package committed
  - [ ] `aarch64-unknown-linux-gnu`
  - [x] `aarch64-unknown-linux-musl`
- [ ] `gccNgPackages.libstdcxx`
  - [x] draft package committed
  - [ ] `aarch64-unknown-linux-gnu`
  - [ ] `aarch64-unknown-linux-musl`
    - Linking errors due to messed up relocations, evidentally because of mixing `-fPIC` and `-fno-PIC`

-------

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Upstream patches

- Prefixed binaries in `-B` dirs
  1. https://gcc.gnu.org/pipermail/gcc-patches/2021-August/576725.html
  2. https://gcc.gnu.org/pipermail/gcc-patches/2021-August/577639.html
  3. https://gcc.gnu.org/pipermail/gcc-patches/2021-August/577640.html
  4. https://gcc.gnu.org/pipermail/gcc-patches/2021-August/577638.html

- Thread model specified per lib
  1. https://gcc.gnu.org/pipermail/gcc-patches/2021-August/577880.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132343
base-commit: 77506e4f258f1922148986a73a713006318e9fe9
