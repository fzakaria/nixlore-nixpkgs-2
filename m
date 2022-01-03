From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] installer/cd-dvd/iso-image: avoid leaking build timestamps on non-x86
Date: Mon, 03 Jan 2022 23:11:48 +0000
Message-ID: <153409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153409
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In some circumstances, adding a file to a directory that does not exist will cause `xorriso` to create that directory with the current timestamp, thus breaking reproducibility. This has caused problems before: https://github.com/NixOS/nixpkgs/pull/75484 .

When `isolinux` is not installed in the ISO, such as on non-x86 systems, the addition of the isolinux splash image caused this problem. I have rearranged the file list to only add the image if the `isolinux` directory will be added, which would have the correct timestamp. I also made sure that the EFI splash image will only be added on EFI-bootable ISOs, hopefully avoiding a similar problem with that configuration (though I haven't tested it). As a bonus, this saves a whole 34K on non-x86 ISOs :)

I have verified that `nix-build ./nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux --check` is still successful on an x86_64-linux system, and that `nix-build ./nixos/release-combined.nix -A nixos.iso_minimal.aarch64-linux --check` is newly successful on an aarch64-linux system with this patch. I also verified that my custom aarch64-linux ISO cross-compiled from an x86_64-linux system is now reproducible as well. I haven't thoroughly checked the reproducibility of the whole ISO closure, but it seems to be reproducible and should not be impacted anyway.

cc: @grahamc @samueldr

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153409
base-commit: defafc9a220440180a34f923be9772d9c89a8197
