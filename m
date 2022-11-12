From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Sat, 12 Nov 2022 01:11:30 +0000
Message-ID: <200782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the error preventing polychromatic from launching.
Fixes #200780

Currently still getting issues when trying to launch the tray applet

error is as follows
```
Gtk-Message: 17:08:55.548: Failed to load module "colorreload-gtk-module"
/nix/store/w8mhmmxvm00c2yr32lhrdys2g7gm57db-polychromatic/bin/..polychromatic-tray-applet-wrapped-wrapped:150: DeprecationWarning: Gtk.StatusIcon.set_name is deprecated
  self.indicator.set_name("polychromatic-tray-applet")
/nix/store/w8mhmmxvm00c2yr32lhrdys2g7gm57db-polychromatic/bin/..polychromatic-tray-applet-wrapped-wrapped:151: DeprecationWarning: Gtk.StatusIcon.set_from_file is deprecated
  self.indicator.set_from_file(icon_path)
/nix/store/w8mhmmxvm00c2yr32lhrdys2g7gm57db-polychromatic/bin/..polychromatic-tray-applet-wrapped-wrapped:152: DeprecationWarning: Gtk.StatusIcon.set_visible is deprecated
  self.indicator.set_visible(True)
/nix/store/w8mhmmxvm00c2yr32lhrdys2g7gm57db-polychromatic/bin/..polychromatic-tray-applet-wrapped-wrapped:225: DeprecationWarning: Gtk.ImageMenuItem.set_image is deprecated
  item.set_image(img)            # GTK3: Deprecated, no replacement!

(.polychromatic-tray-applet-wrapped:149744): Gdk-CRITICAL **: 17:08:55.832: gdk_window_thaw_toplevel_updates: assertion 'window->update_and_descendants_freeze_count > 0' failed
```
###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200782
base-commit: edecccd73c2108206225df1bede853f67faed378
