From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vmTools: Fix missing backing format in runInLinuxImage
Date: Wed, 27 Oct 2021 22:15:25 +0000
Message-ID: <143237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143237
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
With updating qemu to version 6.1.0 the derivation runInLinuxImage is broken.
I updated the test buildInDebian to demonstrate the error:
```
$ nix-build ./pkgs/build-support/vm/test.nix -A buildInDebian
...
running post-install script...
[   28.263737] reboot: Power down
building '/nix/store/8mfxdn4x7yh59ws458c9ppb8jb8ajpcw-deb-compile.drv'...
qemu-img: /build/disk-image.qcow2: Backing file specified without backing format
Detected format of qcow2.
```
Qemu 6.1.0 make the argument backing format mandatory, see https://listman.redhat.com/archives/libvir-list/2021-May/msg00054.html

I added an additional attribute diskImageFormat to runInLinuxImage to fix the problem.

###### Things done
The test buildInDebian is built without error.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143237
base-commit: 850251213a9df6a2f645de43e7e9b4cc6f376cf6
