From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] edk2/OVMF: add hooks for building for IA32 on 64bit stdenv
Date: Sat, 10 Apr 2021 09:01:00 +0000
Message-ID: <118991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118991
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, building for IA32 via pkgsi686Linux stdenv is broken.
This nominally fixes #118985 by allowing you to specify crossIa32, which
overrides targetArch, projectDscPath, buildType.

`nix-build -E 'with import <nixpkgs> {}; pkgs.OVMF.override { crossIa32 = true; }'`

This also moves all the logic for targetArch, projectDscPath, and builtType
into OVMF since that is not used within edk2/default.nix itself

###### Motivation for this change

OVMF 32 bit does not build on 64bit nixos standard environment.s

###### Things done

hooked into my own system:
```
packageOverrides = pkgs: rec {
  edk2 = (pkgs.callPackage ./pkgs/edk2.nix {});
  OVMF = (pkgs.callPackage ./pkgs/OVMF.nix {
    util-linux = pkgs.utillinux;
  });
```
64 bit:
```
% nix-build -E 'with import <nixpkgs> {}; pkgs.OVMF'
/nix/store/ivc0c7xsqgv5sixcbslfn93gcpzxwrvw-OVMF-202011
~ talos % dir /nix/store/ivc0c7xsqgv5sixcbslfn93gcpzxwrvw-OVMF-202011
AutoGen  BuildOptions  FV  GlobalVar_5a9e7754-d81b-49ea-85ad-69eaa7b1539b_X64.bin  Ovmf.map  PcdTokenNumber  X64
```
64 bit stdenv on 32bit:
```
% nix-build -E 'with import <nixpkgs> {}; pkgs.OVMF.override { crossIa32 = true; }'
/nix/store/xcsjqddprha1ykk8v58sjbq80s1rwbwh-OVMF-202011
% dir /nix/store/xcsjqddprha1ykk8v58sjbq80s1rwbwh-OVMF-202011
AutoGen  BuildOptions  FV  GlobalVar_5a9e7754-d81b-49ea-85ad-69eaa7b1539b_IA32.bin  IA32  Ovmf.map  PcdTokenNumber
```
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118991
base-commit: ecd2d63dfded6ebe8020143d59c130d2939c42d0
