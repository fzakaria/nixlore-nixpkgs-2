From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-flashback: fix screenshot key and screen not locking when idle
Date: Thu, 25 May 2023 04:55:19 +0000
Message-ID: <233920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233920
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These auto-started services are failing to start in the gnome-flashback desktop manager service, leaving warnings in the log:

`gnome-flashback-clipboard`
`gnome-flashback-idle-monitor`
`gnome-flashback-media-keys`

Fix the failures by removing the line from `postInstall` in the gnome-flashback package which is deleting the executables for those services, which the build creates in `$out/libexec`.

`gnome-flashback-idle-monitor` is responsible for sending a dbus message when the system is idle, so without it the screen never dims or locks.  When `gnome-flashback-media-keys` is not running, using the PrtScr key to grab screenshots does not work.

`gnome-flashback-clipboard` from my cursory inspection of its source deals with streaming large clipboard transfers and translating clipboard formats.  I have had copy and paste fail to work on my system before this fix, and haven't seen the problem since, but I don't have a reproducible case.

There's one more warning in the log about `gnome-flashback-nm-applet` failing to start, but the executable for that one is not present in `$out/libexec` so it seems to be a separate issue.

###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233920
base-commit: 8600e71498286a239e063e20f2acc55fa4172158
