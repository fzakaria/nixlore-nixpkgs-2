From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] miriway: init at unstable-2022-12-18
Date: Mon, 23 Jan 2023 02:03:13 +0000
Message-ID: <212199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212199
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Packages [Miriway](https://github.com/Miriway/Miriway), an example desktop environment based on the Mir Wayland compositor
- Adds a module for enabling Miriway and providing a system-wide configuration, if desired (similar to WMs like Sway or Awesome, the provided default / system-wide config can be copied to a user's home and adjusted as needed there)

  An example of a configured session
```
ctrl-alt=t:tym
enable-x11=
add-wayland-extensions=all

shell-component=dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY

shell-component=waybar
shell-component=wbg Pictures/miriway-wallpaper

shell-meta=s:synapse
```
\+ some tinkering with `waybar`:

  ![image](https://user-images.githubusercontent.com/23431373/213951385-62fd219f-0b73-4b48-8815-097a14d573b6.png)

I gave writing a `nixosTest` a shot but didn't manage to get Mir to launch in a test VM. It tended to either hard-crash on software rendering due to KMS / EGL stuff being unavailable, or just seemingly do nothing Wayland-y / easy to test on the dummy drivers. Might give this a shot another time.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212199
base-commit: fd4a8714246702880269224271b83b4961331f5a
