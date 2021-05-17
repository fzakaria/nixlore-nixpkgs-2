From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] woeusb: 3.3.1 -> 5.1.0
Date: Mon, 17 May 2021 21:02:51 +0000
Message-ID: <123409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123409
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

WoeUSB has been [moved to its own organization](https://github.com/WoeUSB/WoeUSB) on GitHub and many new versions have been released since 3.3.1.

Note that `woeusbgui` is not being developed anymore and is not in the main repo. I am not sure if such a breaking change warrants something like a separate `woeusb3` derivation for those that do want the GUI.

There is a rewrite called [WoeUSB-ng](https://github.com/WoeUSB/WoeUSB-ng) which seems to provide both a CLI and a GUI. It probably should be packaged separately.

Creating and booting a Windows USB was successful:
```console
$ sudo ./woeusb -d Win10_20H2_v2_English_x64.iso /dev/sdX
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123409
base-commit: 0b6531b9e85efa1b7def209d7ed9bd32311f94ae
