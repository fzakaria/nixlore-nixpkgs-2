From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] linux: groundwork to enable LLVM/LTO builds
Date: Sat, 10 Jul 2021 00:33:22 +0000
Message-ID: <129806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129806
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These patches lay the groundwork to enable us to build the kernel with LLVM
tooling and LTO. It's essentially a collection of fixes for all the roadblocks
I hit while attempting to get things working.

With these changes, you can build a kernel that is fully LTO'd and built with
clang using the following code:
```Nix
{ pkgs ? import ./. { } }:
let
  inherit (pkgs) lib;

  stdenvLLVM =
    let
      llvmPin = pkgs.buildPackages.llvmPackages_12.override {
        bootBintools = null;
        bootBintoolsNoLibc = null;
      };

      stdenv' = pkgs.overrideCC llvmPin.stdenv llvmPin.clangUseLLVM;
    in
    stdenv' // {
      mkDerivation = args: stdenv'.mkDerivation (args // {
        # INFO: This line may seem useless, since we already have lld coming
        # from clangUseLLVM, but it isn't.
        # The lld provided is wrapped "llvm-binutils-wrapper" and will _NOT_
        # work. Adding lld here manually override that one, and works around the
        # issue. The real solution here is to either:
        # 1. Figure out a way to force the usage of the unwrapped bintools
        # 2. Fix our lld wrapper
        nativeBuildInputs = (args.nativeBuildInputs or [ ])
        ++ (with llvmPin; [ lld ]);
      });
    };

  makeLTO = k:
    k.override {
      stdenv = stdenvLLVM;
      extraMakeFlags = k.extraMakeFlags ++ [ "LLVM=1" "LLVM_IAS=1" ];
      argsOverride.structuredExtraConfig =
        with lib.kernel; k.structuredExtraConfig // {
          LTO_NONE = no;
          LTO_CLANG_FULL = yes;
        };
    };
in
  {
    inherit stdenvLLVM;
    linux_latest_lto = makeLTO pkgs.linux_latest;
    linux_lqx_lto = makeLTO pkgs.linux_lqx;
    linux_xanmod_lto = makeLTO pkgs.linux_xanmod;
    linux_zen_lto = makeLTO pkgs.linux_zen;
  }
```
While this is still harder than it should be, it represents a _massive_
improvement from the status quo as currently you must basically sell your soul
to get an LTO'd kernel [see here](https://github.com/lovesegfault/nix-config/blob/bac607e6df306fc38cf76409db76aba53b62ff85/nix/overlays/linux-lto.nix).

###### Things done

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129806
base-commit: 53caacaf56640d04180775aee016d2f16d6f083c
