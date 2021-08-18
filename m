From: "gmfawcett" <gmfawcett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] candle: write user settings to ~/.config/candle, not ${candle}/bin
Date: Wed, 18 Aug 2021 05:11:15 +0000
Message-ID: <134605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134605
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Candle attempts to write user-specific settings into the application
directory (`${candle}/bin`), which is obviously a non-starter for Nix.
Worse, the inability to write settings causes a bad initial UI state,
where the path-visualization area is completely black (because all the
customizable colors, including the background, are incorrectly set to
black). The colors must be readjusted on every execution of the program.

This minor patch sends the settings to `~/.config/candle/settings.ini`
instead, and thereby solves both issues. (In the unlikely case that
`HOME` is not set, `HOME=/tmp` is used as a fallback.)

###### Motivation for this change

To correct an unusable storage location for user settings, and make the program work correctly
out of the box.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134605
base-commit: 2c49a6d8d8e1249d470aa46c1f8feb0f6bab7e0d
