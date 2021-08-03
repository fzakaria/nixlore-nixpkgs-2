From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxConfig: fix build
Date: Tue, 03 Aug 2021 06:05:08 +0000
Message-ID: <132497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132497
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This, in turn, fixes `linuxPackages_custom_tinyconfig_kernel`.

Also added parens to limit the scope of `set -x`'s noise.

###### Things done

I have not validated the fixed `linuxPackages_custom_tinyconfig_kernel` actually runs fine, but this is a "tinyconfig" kernel, which is hard to test for considering it does not even have `printk` to print messages! Though `qemu-system-x86_64 -m 512 --enable-kvm -cpu host -display none -serial stdio -kernel result/bzImage -append "console=ttyS0"` hangs, which makes me think everything is working as expected  ¯\\\_(ツ)\_/¯

Oh, and for the record, `nix-build -A pkgsCross.aarch64-multiplatform.linuxPackages_custom_tinyconfig_kernel.configfile` produces a config file that looks entirely cromulent. The kernel builds, untested too, out of scope :), though I'm confident it works *as much as upstream intends it to work*.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132497
base-commit: 6957df3e090fa3b0c8b8ff3a4edf87211cbb05c3
