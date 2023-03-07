From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ch9344: init at 1.9
Date: Tue, 07 Mar 2023 01:43:47 +0000
Message-ID: <219911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219911
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This package provides kernel module for WinChipHead CH9344/CH348 USB To Multi Serial Ports controller.

The driver source code, along with the chipset datasheets, can be found [here](https://www.wch.cn/downloads/CH9344SER_LINUX_ZIP.html) (language warning: Chinese).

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

I'm new to NixOS so I don't know how to add out-of-tree modules from PR/local git repo to `configuration.nix`. I'm able to include the package to `environment.systemPackages`:
```
...
  nixpkgs.config = {
    # Allow unfree packages
    allowUnfree = true;
    packageOverrides = pkgs: {
      wip = import (fetchGit { url = "/home/user/nixpkgs"; shallow = true;}) { config = config.nixpkg>
    };
  };
...
  environment = {
    systemPackages = with pkgs; [
        wip.linuxKernel.packages.linux_5_15.ch9344
    ...
    ];
  };
```
<s>However, I don't know how to add `ch9344` to `boot.extraModulePackages`.</s> Figured it out and [Wiki updated](https://nixos.wiki/index.php?title=Linux_kernel#Loading_out-of-tree_kernel_modules).

ko generated according to [`Developing out-of-tree kernel modules`](https://nixos.wiki/wiki/Linux_kernel#Developing_out-of-tree_kernel_modules) is loadable and working with real hardware (I have a CH348 board). I also tested [patchPhase](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages#Using_nix-shell_for_package_development) to make sure patch is applied when building against 6.1 kernel.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219911
base-commit: c1329a147a5fc2bb49367f6c2cd84bdfeccade43
