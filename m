From: "inyourfoss" <inyourfoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alsa-scarlett-gui: Fix
Date: Mon, 17 Jul 2023 18:30:21 +0000
Message-ID: <244024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244024
X-GitHub-Login: inyourfoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attemt to fix the desktop integration for alsa-scarlett-gui as it would not show up (at least in Gnome) in any menu.

###### Description of changes
###### Things done
For the fix I added a patch file that changes `Exec = PREFIX/bin/alsa-scarlett-gui` in the resulting .desktop file to the two
lines:
```
Exec = alsa-scarlett-gui %F
TryExec = alsa-scarlett-gui
```
In  pkgs/applications/audio/alsa-scarlett-gui/default.nix I added following line:

`patches = [ ./fix-deskop-integration ];`

###### Goal
This way you must only make sure the executable file is in your PATH environment variable.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244024
base-commit: 4a716c50feec750263bee793ceb571be536dff19
