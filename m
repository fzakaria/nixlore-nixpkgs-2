From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/43] [22.11] armcord: 3.1.4 -> 3.1.7
Date: Wed, 26 Apr 2023 21:05:22 +0000
Message-ID: <228399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228399
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

armcord: 3.1.4 -> 3.1.7
(cherry picked from commit 716bc884badd59a9f7cd2669a4e463bff3c25013) #227937

I'm unsure about whether this backport should get merged, as I consistently get a crash when I press the screenshare button on wayland, that appears to be a regression in v3.1.5, and due to now trying to use setDisplayMediaRequestHandler(), and then having upgraded electron version to 22 in v3.1.7 There is a "legacy" screen capture setting that doesn't, but even with this enabled, it still crashes.
Their build server has an electron 21 build, but it isn't versioned by releases (only has folder for stable and dev) which means we can't get our builds from there.
I think something is missing from the nix build environment that breaks screen capture on electron 22, but I can't figure out what.

###### Description of changes

[3.1.6 -> 3.1.7](https://github.com/ArmCord/ArmCord/releases/tag/v3.1.7)
- Updated Electron
- Disabled automatic Wayland checks
This update may fix some of the issues that you might've encountered when using screenshare in past ArmCord versions (v3.1.5-6).

[3.14 ~~-3.1.5-~~>](https://github.com/ArmCord/ArmCord/releases/tag/v3.1.5)[ 3.1.6](https://github.com/ArmCord/ArmCord/releases/tag/v3.1.6)
- Fixed arRPC not starting
- Updated arRPC enabling process scanning on Linux
- Rewritten the capturer
- Performance tweaks
- Updated translations
- Added disable-autogain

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228399
base-commit: 15b75800dce80225b44f067c9012b09de37dfad2
