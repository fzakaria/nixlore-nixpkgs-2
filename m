From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_gnome-firmware:_3.34.0_=E2=86=92_42.1?=
Date: Thu, 14 Apr 2022 10:59:59 +0000
Message-ID: <168615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168615
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The package is added in https://github.com/NixOS/nixpkgs/commit/08fc2fc7497470336a9018d8c0f57c8019e32bc9, Not sure why 3.36 and 41 are skipped (maybe a project rename happened and repology did not merge these projects? or am I missing something?)

Easier to review commit by commit.

---

https://gitlab.gnome.org/World/gnome-firmware/-/compare/3.34.0...3.36.0

- Dynamically show verify and releases buttons
- Show device and progress when doing updates
- Show the release issues if supplied in the metadata

---

https://gitlab.gnome.org/World/gnome-firmware/-/compare/3.36.0...41.0

- Add support for showing the update message
- Add support for switching branch
- Send the client features at startup
- Show a FDE warning when required
- Show composite devices clearly
- Use libhandy to make UI responsive
- Use the new API from fwupd to avoid blocking the main  thread

---

https://gitlab.gnome.org/World/gnome-firmware/-/compare/41.0...42.1

42~beta:

- Correctly print release flags
- Enable releases leaflet gestures to be more adaptable
- Hide the back button when folded

42.0:

- Port to GTK4
- Add the device branch to the device page
- Allow installing firmware with the AFFECTS_FDE flag

42.1:

- Do not create duplicate request events
- Mark the application as adaptive for mobile
- Do not show crazy remaining time values
- Show how GUIDs are constructed in the UI
- Show the 'No Releases Available' in more cases
- Update the progressbar text for every percentage changed event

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168615
base-commit: 67f3f06ee72b3d02acbe7eac4bd9940221f5a855
