From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/osk-sdl: init
Date: Tue, 02 Aug 2022 13:58:48 +0000
Message-ID: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR introduces:
* a module `boot.initrd.osk-sdl`, which provides an on-screen keyboard to unlock LUKS volumes during initrd, using [osk-sdl](https://gitlab.com/postmarketOS/osk-sdl) acting as a [systemd pasword agent](https://systemd.io/PASSWORD_AGENTS/). This allows osk-sdl to act as one password agent amongst many (TPM, FIDO, console, etc.)
* the osk-sdl package itself
* a test covering osk-sdl: `systemd-initrd-luks-osk-sdl`. See below for screenshots.

osk-sdl is already packaged on [Debian](https://tracker.debian.org/pkg/osk-sdl), [PostmarketOS](https://gitlab.com/postmarketOS/pmaports/-/tree/master/main/osk-sdl), and [more](https://repology.org/project/osk-sdl/versions).

Limitations:

* Currently only supported on `boot.initrd.systemd`, the systemd-based initrd. Additional support can be added later.
* The test is failing on aarch64-linux, as with all other aarch64-linux tests that use systemd-boot: https://github.com/NixOS/nixpkgs/issues/199843.

## Tests performed

Working on:

* a x86_64 physical machine
* a Pinephone
* QEMU x86_64.

Screenshots below.

  QEMU x86_64
![prompt](https://user-images.githubusercontent.com/61303/200154530-354647d8-0c01-4e6f-833c-84ca95af641c.png)

![pw](https://user-images.githubusercontent.com/61303/200154531-51feab1a-7a77-426e-8616-75137577814b.png)

  Pinephone booting
![pinephone](https://user-images.githubusercontent.com/61303/200248025-7756fdce-0d51-4d46-aa2f-5e0b858241b3.jpeg)

  A physical x86_64 machine
![x86_64_desktop_prompt](https://user-images.githubusercontent.com/61303/200155189-1a8a6661-4d38-4dc4-95e7-b63eeb086959.jpeg)
![x86_64_desktop_pw](https://user-images.githubusercontent.com/61303/200155192-f6c9682a-6871-4e67-ac20-bd1abe83a77d.jpeg)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/184833
base-commit: a8c4cb8835a5f91e9dd92397257452be8e551fe0
