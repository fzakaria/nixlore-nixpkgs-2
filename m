From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] xmonad: put the correct xmonad binary in PATH
Date: Sat, 10 Oct 2020 12:00:44 +0000
Message-ID: <100141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100141
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
If `services.xserver.windowManager.xmonad.config` is used, until this pr the module would put the official `xmonad` package in `systemPackages` which is almost certainly not what you want. After this pr, if you e.g. rebuild your config and then restart `xmonad` with `xmonad --restart`, it will take the binary from `PATH` which will be the one you specified in your config.
I also took the liberty to rename some things to hopefully make their purpose more obvious.

Personally I would simply consider the old behavior a bug, but not sure if somebody relies on it for some strange reason?
 
By the way don't get confused by the diff; the relevant line [here](https://github.com/xaverdh/nixpkgs/blob/67eb45ddce9d390e1c9f7f8c709d98ad68cb0bfd/nixos/modules/services/x11/window-managers/xmonad.nix#L114) is unchanged, but `xmonad` is bound to a different value.
 
###### Things done

* Tested this with my own `xmonad` config (which uses `services.xserver.windowManager.xmonad.config`). Should be no-op if not using the `config` option.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/100141
base-commit: 176f45cd764205587c9dd3e8a689b31b62ba943a
