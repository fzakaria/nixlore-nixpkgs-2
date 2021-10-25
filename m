From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Pantheon updates 2021-10-25, 2021-10-26
Date: Mon, 25 Oct 2021 02:59:40 +0000
Message-ID: <142810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142810
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Part of Pantheon 6.0.3 updates (previous one at #142633).

For upcoming package updates, see https://github.com/orgs/elementary/projects/90#column-16173879

Also adds `xdg-desktop-portal-pantheon`.

~~This is ready for review, but I am drafting this as I haven't tested this myself yet.~~ I am testing the change now, but there are some changes I still feel unsure, please help reviewing the changes, thank you!

---

**2021-10-26:**

https://github.com/NixOS/nixpkgs/pull/142810#issuecomment-952425309

**2021-10-25:**

### touchegg

https://github.com/JoseExposito/touchegg/releases/tag/2.0.12
https://github.com/JoseExposito/touchegg/compare/2.0.11...2.0.12

> - Improve pinch gesture detection on touchscreens
> - Honor the XDG basedir specification

`pantheon.touchegg` still works on Pantheon.
The current installation path for configuration files (`$out/share/touchegg/touchegg.conf`) should still be respected.

### granite

https://github.com/elementary/granite/releases/tag/6.1.2
https://github.com/elementary/granite/compare/6.1.1...6.1.2

> - Use values from the Settings Portal when possible
> - Disable horizontal scrolling by default in SettingsPage
> - Updated translations

Not sure if I need to take any actions based on this change:
- https://github.com/elementary/granite/pull/529

### settings-daemon

https://github.com/elementary/settings-daemon/releases/tag/1.1.0
https://github.com/elementary/settings-daemon/compare/1.0.0...1.1.0

> New features:
> - Provide the Settings portal
>
> Improvements:
> - Remove unused dark style gsettings schema
> - Updated translations

`io.elementary.settings-daemon.xdg-desktop-portal.service` starts.
`notejot` (random libadwaita app) now respects dark mode from Pantheon switchboard settings.

- https://github.com/elementary/settings-daemon/pull/31
- https://github.com/elementary/settings-daemon/pull/38
- https://github.com/elementary/settings-daemon/pull/40
- https://github.com/elementary/settings-daemon/pull/31

### portals

(First release) https://github.com/elementary/portals/tree/1.0.0
https://github.com/elementary/portals/releases/tag/1.0.0

> - Add OpenURI Portal

`xdg-desktop-portal-pantheon.service` starts.
FYI, there is a WIP https://github.com/elementary/portals/tree/demo/demo and [I packaged this](https://gist.github.com/bobby285271/914213da5814bab1d5216c18bb9829f0), not sure if it is useful though.

### wingpanel-indicator-network

https://github.com/elementary/wingpanel-indicator-network/releases/tag/2.3.1
https://github.com/elementary/wingpanel-indicator-network/compare/2.3.0...2.3.1

> Fixes:
> - Don't launch Captive Network Assistent with full connectivity
> 
> Minor updates:
> - Updated translations

---

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142810
base-commit: 22a500a3f87bbce73bd8d777ef920b43a636f018
