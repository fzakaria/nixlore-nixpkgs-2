From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pulseaudio: enable advanced bluetooth codecs
Date: Sat, 09 Apr 2022 15:50:11 +0000
Message-ID: <168012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168012
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Pulseaudio-15.0 features support for additional advanced bluetooth audio codecs such as *aptX* or *ldac*. These are provided by gstreamer, which had been disabled so far.
This PR builds pulseaudio with gstreamer and enables aptX support.

It depends on (or already includes the changes of) PR #167983

###### Discussion, Call for Feedback

1. As adding gstreamer as a dependency increases the closure size of pulseaudio, I am open to hide this feature behind a flag and only enable it in `pulseaudioFull`. On the other hand, supporting all possible codecs might be expected when enabling bluetooth support already.

2. I need testers with bluetooth devices supporting aptX and ldac for this. Both codecs are exposed successfully to bluetoothd and I successfully tested aptX on a device, but do not have any bluetooth audio hardware supporting ldac.

**Testing instructions**:
It'd be best if you can rebuild your whole system against this branch or at least use nixos-unstable as a base. I only dared to throw in this `pulseaudioFull` package into an otherwise stable release on my production machine.
Recent `pavucontrol` releases include support for switching bluetooth audio codecs (see screenshot below). If you have a device that is known to support aptX or ldac, please check whether that codec appears in the list.

![Screenshot_20220408_201751](https://user-images.githubusercontent.com/1479555/162581435-2d5c189f-3c76-4534-8fd1-ebeb1b4df9ac.png)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/168012
base-commit: 9eedd2d75217cfd093a7dec8c35b85c013555a5f
