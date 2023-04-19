From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt6.qtwebengine: patch to fix xkb layout crash
Date: Wed, 19 Apr 2023 15:27:47 +0000
Message-ID: <227077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227077
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

See https://github.com/NixOS/nixpkgs/issues/226484

Without this patch, running qt6 applications that make use of qtwebengine while having a custom xkb keyboard layout configured causes a crash like so:

(taken from the linked issue)
```
xkbcommon: ERROR: Couldn't find file "symbols/fc660c" in include paths
xkbcommon: ERROR: 1 include paths searched:
xkbcommon: ERROR:       /nix/store/18kg67dfchk2l7ni9i0hrpbdspbxlrzw-xkeyboard-config-2.33/share/X11/xkb
...
[282321:282350:0416/224135.195895:FATAL:xkb_keyboard_layout_engine.cc(652)] Keymap file failed to load: fc660c
<crash>
```
A fairly minimal repro can be found [here](https://github.com/euank/kitchen-sink/tree/d58cff1793776263091b86e69facf935114b717e/nix/qt6-repro), it's effectively:
```nix
          services.xserver = {
            layout = "test";
            extraLayouts.test = {
              description = "test";
              languages = [ "eng" ];
              symbolsFile = "${pkgs.xkeyboard_config}/share/X11/xkb/symbols/us";
            };
          };
```
And then using x11 and launching a qt6 app like `anki` or `${calibre}/bin/ebook-viewer`

This patch fixes the above crash, and on my machine it appears that alternative layouts work correctly in qt6 applications.

Specifically, I tested if alternate layouts worked by changing `symbols/us` to `symbols/ru` in the above, and then verifying typing in various fields of `ebook-edit` (also in calibre, crashes without this patch) saw `ru` characters.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227077
base-commit: 84653ac6c75d5bafd9b656a5f5433777862a07e8
