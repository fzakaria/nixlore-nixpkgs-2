From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rav1e: Fix cross-compiling
Date: Sun, 30 May 2021 22:54:18 +0000
Message-ID: <125000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125000
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Without this patch:
```
$ nix-build -E 'with (import ./. {}).pkgsCross.riscv64; rav1e'
/nix/store/ayrf1k443paf05kg721l393b2w8gcxb7-rav1e-riscv64-unknown-linux-gnu-0.4.1
$ file /nix/store/ayrf1k443paf05kg721l393b2w8gcxb7-rav1e-riscv64-unknown-linux-gnu-0.4.1/lib/librav1e.so.0.4.1
/nix/store/ayrf1k443paf05kg721l393b2w8gcxb7-rav1e-riscv64-unknown-linux-gnu-0.4.1/lib/librav1e.so.0.4.1: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, with debug_info, not stripped
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - Tested the dynamic library with example programs in `libheif`
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125000
base-commit: 49399d64e4c96a4655cde45054a365f7436cb2cf
