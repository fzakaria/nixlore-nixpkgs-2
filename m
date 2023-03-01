From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] microdude: init at 2.3
Date: Wed, 01 Mar 2023 15:08:22 +0000
Message-ID: <219003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add the microdude application: a GTK Python program that interfaces with the Arturia Microbrute analogue synth.

I'm new to nix and nixos, and have [another open PR for a different audio program (shuriken)](https://github.com/NixOS/nixpkgs/pull/216837).

This one works fine and connects to my Microbrute when run with the following:
```
cd pkgs/applications/audio/microdude/
nix-build -E 'let pkgs = import <nixpkgs> { }; in pkgs.python3Packages.callPackage ./default.nix {}'
result/bin/microdude
```
But fails when run from the root of nixpkgs with the following:
```
$ nix-build -A microdude
# lots of happy-looking build output
$ result/bin/microdude 
Traceback (most recent call last):
  File "/nix/store/w03lfbrl2jasp75x16cqbbs1iz7j5nvy-microdude-2.3/bin/.microdude-wrapped", line 18, in <module>
    editor.main()
  File "/nix/store/w03lfbrl2jasp75x16cqbbs1iz7j5nvy-microdude-2.3/lib/python3.10/site-packages/microdude/editor.py", line 423, in main
    self.init_ui()
  File "/nix/store/w03lfbrl2jasp75x16cqbbs1iz7j5nvy-microdude-2.3/lib/python3.10/site-packages/microdude/editor.py", line 121, in init_ui
    self.main_window.connect(
TypeError: <Gtk.Window object at 0x7f7b882aef00 (GtkWindow at 0x1f66530)>: unknown signal name: delete-event
```
Have I done something weird with the GTK dependencies?

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219003
base-commit: 1e00e82f9d195490f84df4eba962c1b8db63d8c4
