From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] lvm: cleanups
Date: Sun, 12 Jul 2020 21:16:00 +0000
Message-ID: <93024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes quite some fixes to lvm2 accumulated while working on enabling cryptsetup support in systemd (https://github.com/NixOS/nixpkgs/pull/66856). I intend to rebase #66856 on top of the changes here.

lvm2 is now a multi-output derivation, which helps for closure size reduction, but also becomes necessary as soon as you try to build systemd with cryptsetup support (that requires the libdevmapper component of lvm2) - due to lvm itself also containing references to libsystemd (via their shipped systemd generators).

Properly splitting this avoids getting rid of hacks like `systemd_with_lvm2`.

This also contains quite some cleanups in the unit itself, making it more maintainable in the longer run.
```
nixos/tests/installer: lvm: test lvm2-pvscan@ units
nixos/test/installer: add postBootCommands
systemd_with_lvm2: remove
nixos/tasks/lvm: add dmeventd and lvmthin support
lvm2: only split bin and lib out from out if cmdlib isn't enabled
lvm2: fix location to systemd-run invocation
lvm2: fix paths to use /run instead of /var/run.
lvm2: add multiple output support
lvm2: don't embed ./configure line in lvm2 binary
lvm2: make --enable-cmdlib optional
lvm2: 2.03.01 -> 2.03.09
lvm2: fetch sources from http instead of git
lvm2: add myself as maintainer
lvm2: cleanups, make udev optional
lvm2: remove unused default.upstream file
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93024
base-commit: 0e93ae3f67c84385937bda0bb61db89c847fba20
