From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildFHSUserEnv: fix error when share/glib-2.0/schemas is a link
Date: Wed, 16 Mar 2022 13:00:31 +0000
Message-ID: <164420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164420
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes an error with
```
nix-build --expr 'with import <nixpkgs> {}; buildFHSUserEnv { name = "test"; targetPkgs = pkgs: with pkgs; [ gtk3 glib.dev ]; }'
```
```
created 1369 symlinks in user environment
ln: failed to create symbolic link '/nix/store/hfxdvdjaf4slwn2xhmm7v4kdmbaf9fzp-test-usr-target/share/glib-2.0/schemas/org.gtk.Demo.gschema.xml': Permission denied
ln: failed to create symbolic link '/nix/store/hfxdvdjaf4slwn2xhmm7v4kdmbaf9fzp-test-usr-target/share/glib-2.0/schemas/org.gtk.Settings.ColorChooser.gschema.xml': Permission denied
ln: failed to create symbolic link '/nix/store/hfxdvdjaf4slwn2xhmm7v4kdmbaf9fzp-test-usr-target/share/glib-2.0/schemas/org.gtk.Settings.Debug.gschema.xml': Permission denied
ln: failed to create symbolic link '/nix/store/hfxdvdjaf4slwn2xhmm7v4kdmbaf9fzp-test-usr-target/share/glib-2.0/schemas/org.gtk.Settings.EmojiChooser.gschema.xml': Permission denied
ln: failed to create symbolic link '/nix/store/hfxdvdjaf4slwn2xhmm7v4kdmbaf9fzp-test-usr-target/share/glib-2.0/schemas/org.gtk.Settings.FileChooser.gschema.xml': Permission denied
```
This seems to have been introduced by #161739, @Artturin.

WIP because:

- [x] bubblewrap probably needs the same fix
- [ ] should this script be moved to a common location?
- [x] remove verbose copy
- [ ] use something safer than `.old`?
- [ ] is `*` okay without dotglob?
- [ ] perhaps there's a better/existing way of replacing a link with a directory containing links?
- [ ] what do I need to test to know I didn't break anything?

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164420
base-commit: 76760f593d03cc535bd049a9acc3591cb875146c
