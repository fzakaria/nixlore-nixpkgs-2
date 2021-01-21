From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/libinput: change mouse device defaults
Date: Thu, 21 Jan 2021 15:00:38 +0000
Message-ID: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This commit changes some mouse device defaults that doesn't make sense (generally) for a mouse, like `tapping`/`tappingDragLock` or `middleEmulation` (it works in mouses, but unless you have a mouse with
only 3 buttons it doesn't make much sense to have it enabled). They're now set to false or null depending of the case.

Since those options can still be useful in some exotic cases, instead of disabling those options in mouse, I set them with `visible = false;`. This way, they don't show in manual, but in the case the user needs it can still be set.

Also, I moved `services.xserver.synaptics` config from `services.xserver.config` to `services.xserver.inputClassSections`. The reason is the same as stated here: https://github.com/NixOS/nixpkgs/pull/108909/files#r555458053.

Added some tests for `services.xserver.libinput` module to make sure it will keep working as it should.

Continuation of PR #108909.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110350
base-commit: 2e9689d0557d1cc5580ae649461454ce3b1c701d
