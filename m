From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cinnamon.cinnamon-control-center: Fix some localization issues
Date: Wed, 02 Nov 2022 10:23:00 +0000
Message-ID: <199139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199139
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Helps https://github.com/NixOS/nixpkgs/issues/121307 (note that this PR does **not** fully address that issue)

cinnamon-settings is a weird app, some of the modules are actually loaded from the external cinnamon-control-center app (which is a forked gnome-control-center but most users never directly opens it), so to fix translations sometimes you need to fix there.

We do pass `localedir` to cinnamon-control-center, but cinnamon-control-center does not always respect this and [what they do is](https://github.com/linuxmint/cinnamon-control-center/search?q=%2Fusr%2Fshare%2Flocale):
```c
bindtextdomain (GETTEXT_PACKAGE, "/usr/share/locale");
```
The situation is still better than the previous Pantheon, though, and we can resolve most issues by simply `sed` all the paths so I am doing it here. Making proper fix on upstream [is possible](https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-895720580) but I don't have the time so far, note that is still a little different from Pantheon since cinnamon-control-center does not contain the translations itself and again it is loaded from external packages :sleeping:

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199139
base-commit: a704b9029586266f63807f64a6718f1a65b0f83b
