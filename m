From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Xsessions rework
Date: Sun, 01 Nov 2020 06:31:18 +0000
Message-ID: <102322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102322
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Note: `xcfg := config.services.xserver`

A summary of how xsession files are currently generated and used:
1. Enabled desktop managers and window managers append their startup scripts to  `xcfg.desktopManager.session` and `xcfg.windowManager.session` resepctively.
2. One final startup script is generated for every possible pair of desktop managers and window managers by concatenating their startup scripts together and is used to further generate the xsession files. ([source](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L415-L476)) The generated packages are stored in `xcfg.displayManager.sessionPackages`.
3. The packages are then combined into a single package (`xcfg.displayManager.sessionData`) which can be consumed by different display managers (sddm, gdm, etc.)

This generation method is less than ideal because:
1. It will generate xsession files that start window managers for desktop managers that don't support external window managers (such as gnome)
2. The generated startup script is overly simplistic: it simply starts the window manager before starting the desktop manager. This ignores the fact that some desktop managers need special treatments when used together with an external window manager. For example, KDE [requires](https://userbase.kde.org/Tutorials/Using_Other_Window_Managers_with_Plasma) the environment variable `KDEWM` to be set. This also means that the window manager will not have its environment varibles set by the desktop manager, which causes issues like #94482.

###### Summary of this change

An option `supportExternalWM` which defaults to false is added for all desktop managers. Desktop managers that support external window managers should set this option to true and provide a function `genStart` that accepts a package (the binary/startup script of the WM) or null (when the DM is used without an external WM) and returns a string (the final startup script for the DM). The generation method is also changed to adapt to this option.

Note that #100057 will have to change if this pr is merged.

This pr will close #82074, close #94482

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102322
base-commit: 89220945cb84f697155a3fd807f74e39dab2fc9b
