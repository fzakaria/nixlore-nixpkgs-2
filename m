From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] nixos/kexec-boot: various improvements
Date: Mon, 28 Nov 2022 07:53:15 +0000
Message-ID: <203415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203415
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Improve the robustness, compatibility, speed and features of the kexec bootstrap machinery. I wanted to install a system with this functionality and made some changes to get it suitable for purpose for that. May be easier to review commit by commit.

Headline changes:

* Improve speed by using the `kexec_load_file(2)` system call when possible; this resulted in a boot speed improvement of over an order of magnitude on my AArch64 test machine, although I imagine the impact is probably more limited on x86-64.

* Use `systemctl kexec` when possible to ensure that disks are unmounted cleanly and services are stopped gracefully.

* Generate a standalone tarball (well, relatively standalone; you need `kexec(8)` and optionally `cpio(1)`, but a more complete bundler could be built on top of this) to allow bootstrapping without an existing Nix installation and save redundant downloads. `system.build.kexecTree` is still there for those who want it.

* Add `--ssh-authorized-keys` and `--append` options to allow using a Hydra-built `kexecTarball` in more circumstances (like the primary use case of bootstrapping remote servers) without writing system configuration and rebuilding a whole netboot image.

Unresolved questions:

* Should there be a way to overlay more into the booted system than just an `authorized_keys` file? I figured that's what most people (including me) will require and if you want other files in the installation environment you can probably mount the existing disk partitions after the fact, but it would be simple to implement. Mostly I couldn't figure out a good interface for it (e.g. where should the files go?) and worried it'd be feature creep; you can always create a custom configuration if you need to get fancier.

* Perhaps instead of building `authorized_keys` injection into this it could be parsed from a kernel command-line parameter, so that the other installer formats could benefit from it too? (But it seems fussy to parse out of there, and you'll likely have at least a serial console if nothing else with most other installer formats.)

* Is setting `system.stateVersion` in `netboot.nix` appropriate? Maybe there's a reason it's in the `.iso` installer and not there that I'm missing, or maybe it should go into `installation-device.nix`?

* Would it be useful to use kernel parameters like `panic=30 boot.panic_on_fail` by default to automatically restore the system to a working configuration in case of boot failure when you have no way of monitoring it?

* Are there backwards compatibility concerns with replacing `kexec` with `kexecTarball` wholesale in `release.nix`? I suppose 23.11 will release with the old form?

* Is linking to Hydra in the documentation okay? The various `nixos.*` image/installer jobs are not very discoverable in general, so I felt a pointer in the manual was warranted, although search doesn't work very well and there's seemingly no good way to link to jobs independent of release versions.

* Does this warrant a release notes entry?

cc @flokli (author of original code)

cc @Mic92 (I only just noticed [nix-community/nixos-images](https://github.com/nix-community/nixos-images) now after finishing these changes; maybe you have comments?)

@ofborg text kexec

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203415
base-commit: f2f39a2aff7a458d05f205a63d805029ae8f5be5
