From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpvmenu: init at unstable-2018-10-23
Date: Mon, 01 Jun 2020 14:06:46 +0000
Message-ID: <89309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89309
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add a popup-menu to mpv.

This package cannot live under `mpvScripts` because it connects to mpv through ipc and is not loaded by mpv. It must be started externally.

Testing:
1. Start mpv with `--input-ipc-server=/var/run/user/$UID/mpv.sock` (hardcoded path in the package)
2. Add the following to input.conf `MOUSE_BTN2 script_message popup_menu` to have right-click trigger the popup-menu
3. Start the binary with `mpvmenu --log-level debug`

I have tested the binary on Gnome with X11 and Wayland as well as Sway.
It only worked on X11.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89309
base-commit: 052fa90e82d01e866c9a130d58f1a72fc007c4ac
