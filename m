From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] snes9x-gtk: fix GSettings crash when opening file picker
Date: Sun, 05 Jul 2020 19:09:23 +0000
Message-ID: <92364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92364
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Without this, when pressing the "Open ROM Image" button, the application crashes:
```
(snes9x-gtk:30675): GLib-GIO-ERROR **: 21:05:41.941: No GSettings schemas are installed on the system
zsh: trace trap (core dumped)  snes9x-gtk
```
Issue seems to have gotten introduced with [this commit](https://github.com/NixOS/nixpkgs/commit/d13a19cfbaf43b1ad2fcf835b1a05410c2f98bcb).

This makes it impossible to pick a ROM, so the application is essentially useless. When adding `wrapGAppsHook` back as a `nativeBuildInput`, the issue doesn't seem to occur anymore. Not sure why this was removed in the first place.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92364
base-commit: 6f1a37a4f1cdc86e03f98ed1508b1a93f246bf6e
