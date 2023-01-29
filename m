From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slack: fix verbose logs
Date: Sun, 29 Jan 2023 16:34:53 +0000
Message-ID: <213400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213400
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

When run via the .desktop, the Slack desktop client produces significantly verbose logs to the system log (can be verified with `journalctl -fb`).

This issue has been addressed in other distributions by using the -s flag to mute the logs, when run via the .desktop file:

- The issue also happens in Flatpak and they fixed it by adding the -s flag to the flatpak configuration: https://github.com/flathub/com.slack.Slack/issues/79, https://github.com/flathub/com.slack.Slack/commit/775e5c0a12396cacbc050d524e8926e5f7804b57
- In the Arch Linux AUR package, the desktop shortcut is patched to add the -s flag since April 2020: https://aur.archlinux.org/cgit/aur.git/commit/slack-desktop.patch?h=slack-desktop&id=679369b5ec484235f8f6d77d42732528ce9ed299 ("Added `-s` option to Exec line in slack.desktop to mute debug logs").

The desktop shortcut is changed to add the `-s` flag.

This does not affect the wrapper script in any way, so the user is still able to view these logs, if desired, by running slack in a terminal.

cc. @mmahut, @maxeaubrey as maintainers.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213400
base-commit: a4acf73f335f46db3043035c75f1c54dc60339bf
