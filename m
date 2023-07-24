From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/5]_qgnomeplatform:_0.8.4_=E2=86=92_0.9.1?=
Date: Mon, 24 Jul 2023 10:22:27 +0000
Message-ID: <245166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245166
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not tested but open an early draft to avoid duplicate work...

### Debug
```
$ QT_LOGGING_RULES="qt.qpa.qgnomeplatform*=true" some-application
```
Specifically, if cursor theme not working on Qt apps, then you might mess up one of the following:
```
$ echo $XCURSOR_THEME
$ cat ~/.local/share/icons/default/index.theme
$ cat ~/.icons/default/index.theme
```
Specifically, if you have unexpected mixed light/dark view, try restart the app

### To test

Still testing... I guess, we need to test a matrix of:

- GNOME Wayland, GNOME X11, Cinnamon, Pantheon, random other desktop
- Qt5 app, Qt6 app
- QT_STYLE_OVERRIDE is adwaita, QT_STYLE_OVERRIDE is adwaita-dark, none
- Adwaita, Adwaita-dark, random light theme, random dark theme as GTK theme
- No support `org.freedesktop.appearance.color-scheme`, no preference, prefer light, prefer dark

? :upside_down_face:

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245166
base-commit: d250621e5a0513274dc8daec7385b09384313c68
