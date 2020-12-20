From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Firmware and kernel patch for Realtek RTL8761b
Date: Sun, 20 Dec 2020 15:59:59 +0000
Message-ID: <107263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107263
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Proprietary firmware is required to get the Bluetooth controller chip Realtek RTL8761b to work on Linux. Support was added to Linux [in this commit][linux-commit]. However, the Linux kernel versions in nixpkgs including this commit (5.9 and 5.10) seem to have [another Bluetooth bug](https://bugzilla.kernel.org/show_bug.cgi?id=210453) that keeps this from being useful.

I backported [the commit][linux-commit] to Linux 5.4, as the surrounding code was not compatible with directly including the commit. The firmware package is based on an [AUR package](https://aur.archlinux.org/packages/rtl8761b-fw/). I tested this on my NixOS x86_64 system using a USB Bluetooth controller with a RTL8761b chip.

[linux-commit]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=04896832c94aae4842100cafb8d3a73e1bed3a45


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107263
base-commit: 8c334161bdda340625c85ac3aadd5582ac9fd476
