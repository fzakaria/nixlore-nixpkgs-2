From: "CamoCatX" <CamoCatX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Added security to hardened.nix profile
Date: Wed, 09 Aug 2023 02:18:34 +0000
Message-ID: <248060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060
X-GitHub-Login: CamoCatX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

### Added new security measures:
  Coredump: It can expose information, such as passwords or private keys
    https://www.cyberciti.biz/faq/disable-core-dumps-in-linux-with-systemd-sysctl/
    https://search.nixos.org/options?channel=23.05&show=systemd.coredump.enable&from=0&size=50&sort=relevance&type=packages&query=coredump

  security.sudo.execWheelOnly: This mitigates exploits like CVE-2021-3156.
    https://search.nixos.org/options?channel=23.05&show=security.sudo.execWheelOnly&from=0&size=50&sort=relevance&type=packages&query=security.sudo.execWheelOnly

Removed the memory allocator, scudo. It crashes applications such as Firefox (can use in safe mode) and minecraft.

### Possible additions:
 Firejail: An application to sandbox apps. like firefox. https://nixos.wiki/wiki/Firejail. If one application is compromised, then it cannot inherently spread to the whole system. An example config would be something like this:

>programs.firejail.enable = true;
>
>  #Firefox config
> programs.firejail.wrappedBinaries = {
>    firefox = {
>      executable = "${pkgs.lib.getBin pkgs.firefox}/bin/firefox";
>        profile = "${pkgs.firejail}/etc/firejail/firefox.profile";
>    };
>    };
- Built on platform(s)
  - [X ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248060
base-commit: 99651564e6697e2b6355cf8ae6ee0d3c525b565d
