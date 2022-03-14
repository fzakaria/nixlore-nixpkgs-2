From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Mon, 14 Mar 2022 16:01:31 +0000
Message-ID: <164129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found installing NixOS in a LXC container to be quite cumbersome. I expected there to be a module that I can include in my system config to abstract over the LXC specific configuration so I can configure my system like any other machine, as `qemu-guest.nix` does.

But I found only `nixos/modules/virtualisation/lxc-container.nix`, which seems to also provide configuration for an installation image, e.g. by setting an empty password and configuring sshd.

So this also addresses https://github.com/NixOS/nixpkgs/issues/9884.

###### Description of changes

I introduced the following structure:

- `profiles/lxc-container.nix` provides configuration that you *always* want to have inside a lxc container. This also includes the possibility to generate a tarball from system config, to easily deploy a container with the same configuration. This is also included in `hardware-configuration.nix` if `nixos-generate-config` detects that we are running in a lxc container.
- `virtualisation/lxc-image.nix`  imports `profiles/lxc-container.nix` and provides additional config for creating the installation images.
- `virtualisation/lxc-container.nix` is deprecated and points to `virtualisation/lxc-image.nix`. Could be removed after the next release.

Also I took the liberty to remove the `sys-kernel-debug.mount` unit in the profile, as my deployment doesn't complete otherwise. But I have no idea what the unit does.

For testing I ran the following NixOS tests: `lxd-image` `lxd-image-server` `lxd-nftable` `lxd`
Also I built the `containerTarball` attribute: `nix-build -A containerTarball.x86_64-linux nixos/release.nix`

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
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
GitHub: https://github.com/NixOS/nixpkgs/pull/164129
base-commit: 0c76e36189d8319a0c822246c9c4270347f83db1
