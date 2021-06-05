From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Use LLVM's libunwind on RISC-V
Date: Sat, 05 Jun 2021 03:56:00 +0000
Message-ID: <125753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125753
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The author of the nongnu libunwind has [stated](https://github.com/libunwind/libunwind/issues/99) that he has no intention to implement support for RISC-V, so for RISC-V platforms let's switch to LLVM's implementation like [what Gentoo did](https://github.com/gentoo/gentoo/commit/c15afd7cd060d8f46ab636befd20086dc9fd9aeb).

strace does not support LLVM's implementation which lacks `libunwind-ptrace`, but there's no actual feature degradation since the nongnu libunwind doesn't work on RISC-V anyways.

Tested:
- `xorg.xorgserver` builds on riscv64
- The nongnu `libunwind` does *not* build on riscv64 :broken_heart:

More information:
- https://github.com/JuliaLang/julia/issues/30154
- http://clang-developers.42468.n3.nabble.com/libunwind-relation-between-llvm-libunwind-and-nongnu-libunwind-td4053288.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](./CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125753
base-commit: afdb5675a180f347bfa8ae909d4e419fb8b151bd
