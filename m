From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Tue, 07 Feb 2023 17:08:09 +0000
Message-ID: <215158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I've added a new set of packages, `opensmalltalk-vm`, which builds various versions of the VM from the [opensmalltalk-vm](https://github.com/OpenSmalltalk/opensmalltalk-vm) project. Some of this code is already packaged in the `squeak` package, but there are a few differences between how I've done it and how it's done there:
- the `squeak` package only currently supports `x86-64_linux` (that was the impetus for me to take a look, I'm on `aarch64-linux`). This patch includes VMs for `x86-64-linux` and `aarch64-linux`, and it should be straightforward to include other platforms that opensmalltalk-vm supports.
- the `squeak` package bundles a Squeak image and sources with the VM. I think it makes sense for nixpkgs to include _just_ the VM, since that the part that needs to be compiled for each platform. The image is a binary blob that users can download separately. At the very least, I think they should be in separate packages so they VMs and images can be mixed and matched.
- The way the opensmalltalk-vm repository is set up, each platform has a subdirectory of the `building` directory, which contains a directory for each version of the VM (stack vs cog, squeak vs newspeak), which contains a build directory for variations of that VM (release, debug, assert). Each build directory contains an `mvm` shell script that cleans and prepares the build directory, invokes a OS-specific `configure` script with the right set of flags, and runs `make install` (roughly). The `squeak` package hooks into the build system by modifying the `mvm` script to be suitable as a `configure` script, by removing the parts that prompt for user input and run `make install`; the import bit is the way that `configure` is invoked, since this is what defines the VM version. I've found this method to be brittle, since different `mvm` scripts have different structures. Instead, in this patch I manually read the `mvm` scripts for each VM type and wrote down the configure flags in a file (`vms.nix`), allowing me to invoke the OS-specific `configure` script directly. From there the regular `stdenv` build process works pretty much fine.
- This package includes multiple types of the VM for each platform, so `opensmalltalk-vm` is an attrset containing multiple derivations.

Because I'm not familiar with the `squeak` package, I thought it was best to leave it alone and to make a new package. Maybe if this develops enough, it can replace that package eventually.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`) (only on `aarch64-linux`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215158
base-commit: 1fed46780de6d76c171e9ea70aa681f0c13fc949
