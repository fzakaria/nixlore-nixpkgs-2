From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] facetimehd: support sensor calibration files
Date: Tue, 15 Mar 2022 01:27:57 +0000
Message-ID: <164185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164185
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds a new (non-free) firmware package called `facetimehd-calibration` that contains the [sensor calibration files][1] necessary for proper color reproduction on the Facetime HD webcam used in some MacBooks. Driver support for these is experimental, so as [suggested][2] by @Artturin on Matrix these are put behind a new, disabled-by-default NixOS option, `hardware.facetimehd.withCalibration` (as well as `hardware.enableAllFirmware`).

To avoid downloading the full 518 MB Boot Camp driver ZIP, the derivation only requests the byte range corresponding to the raw Deflate stream for the archive member we need, adds a valid gzip header and footer and decompresses the result. I’ll admit this is more than a bit insane (more so even than the way `facetimehd-firmware` cuts up the DMG file it needs), but I don’t see an easier approach here.

The new package specifies the same maintainers as the existing `facetimehd-firmware`, i.e. @womfoo and @grahamc; I’m not sure this is appropriate, so please approve or deny this. Many things are also shamelessly cribbed from there, so if I did something strange don’t assume I knew what I was doing.

[1]: https://github.com/patjak/facetimehd/wiki/Extracting-the-sensor-calibration-files
[2]: https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$OjVKqsraCcXuR3P764ZJAz1ZAz34TU1FSvyo4ytD3yU?via=matrix.org&via=nixos.dev&via=stratum0.org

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
   - [x] On my machine, `facetimehd` successfully picked up the calibration files, and color is indeed improved.
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164185
base-commit: 803ff494100be574d74137ffa1ba3ce6f069c41c
