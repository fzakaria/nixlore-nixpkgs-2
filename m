From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub2: fix grub-kbdcomp
Date: Fri, 09 Oct 2020 12:06:35 +0000
Message-ID: <100078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100078
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `grub-kbdcomp` command was calling `ckbcomp` directly without patching to provide its path in the nix store. As a result the command was crashing because `ckbcomp` was not found.

###### Motivation for this change
This change adds the option `kbdcompSupport` and fixes `grub-kbdcomp`:
* when `kbdcompSupport = true` the command works correctly
* when `kbdcompSupport = false` (default value) the command is replaced with an explanation message (is this a good thing?)

This will also help with #41247 since a possible solution for this issue uses `grub-kbdcomp`.

The motivation for adding an option is to avoid bringing `ckbcomp` and its dependencies (some part of x11 as `xkeyboardconfig`) when we only want to use grub.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100078
base-commit: e1722a6d58b8c656fc01e3131481f2bb2ee95866
