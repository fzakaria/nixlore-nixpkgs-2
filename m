From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/flatpak: fix launching flatpaks with `DBusActivatable=true`
Date: Wed, 22 Mar 2023 17:16:21 +0000
Message-ID: <222569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222569
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes #138956

At the moment, flatpak packages containing the line `DBusActivatable=true` fail to launch from both the app menu or via the `gtk-launch` command.

`journalctl` output:
```
Mar 22 13:06:49 snowflakeos systemd[10420]: dbus-:1.1-org.gnome.design.Palette@0.service: Failed at step EXEC spawning flatpak: No such file or directory
░░ Subject: Process flatpak could not be executed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The process flatpak could not be executed and failed.
░░ 
░░ The error number returned by this process is ERRNO.
```
###### Things done

- Add `/run/current-system/sw/` to systemd's `DEFAULT_PATH_NORMAL`. Allowing it to check and execute more than just systemd commands.

- Make `services.flatpak.enable` use `services.dbus.implementation = "broker"`.
  https://github.com/NixOS/nixpkgs/issues/138956#issuecomment-1343907051

- Compile `at-spi2-core` with a path to `dbus-broker`
   Fixes issue with a11y when `services.dbus.implementation = "broker"` is set.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222569
base-commit: 635998af84cca156385f649281b48f5034d8d01f
