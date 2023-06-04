From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] Update azure image. POC without azure agent.
Date: Sun, 04 Jun 2023 08:48:19 +0000
Message-ID: <235902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235902
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
The PR is draft for an updated nixos azure config, it seems that the azure config is less updated and used than other cloud images.

In this PR we are setting up nixos on azure without agent, as microsoft have described [her](https://learn.microsoft.com/en-us/azure/virtual-machines/linux/no-agent) and [her](https://learn.microsoft.com/en-us/azure/virtual-machines/linux/create-upload-generic). With the nature of nixos we do not need the full agent. Without the agent we get a simpler config with better control on state and what is going.

### Files
* azure-image.nix config to build image
* azure-init.nix config for first boot. Only need for first nixos generation
* azure.nix base config that you should base you config on

### What have been done
* Tried to clean up azure files in the virtualization folder. Have removed and deleted some files. Should probably also check if `nixos/maintainers/scripts/azure + azure-new`is up to date and update or remove.
* Disabled azure agent and instead added signal ready to azure service.
* Get hostname from azure
* Create admin user from azure config
* Option to get ssh authorized_keys from azure config
* Option to execute azure userdata at boot
* Update storage udev rules

### Things to consider
- [ ] Option to support Generation 2 azure vms (uefi boot)
- [ ] What about entropy seed?
- [ ] Time server? Use azure?
- [ ] Is it possible with ZFS filesystem with nixos on Azure?
- [ ] To get more users to nixos image for azure. Maybe consider to get NixOS as an image in the Azure Marketplace or share it with a community [Azure compute gallery](https://learn.microsoft.com/en-us/azure/virtual-machines/azure-compute-gallery#community-gallery). Then we can make it as an install option on nixos.org as for [Amazon image](https://nixos.org/download.html#nixos-amazon)
- [ ] Would be nice for emergency to get login in the serial-console and grub boot menu to work. Set right kernel modules and config.
- [ ] Check and update kernel modules
-[ ] Azure ad ssh login. https://learn.microsoft.com/en-us/azure/active-directory/devices/howto-vm-sign-in-azure-ad-linux
- [ ] Add the option to turn on azure agent if someone wants to use it?
- [ ] ...

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235902
base-commit: 83fe300f2b0f874f9aff8da48766a8e835931c48
