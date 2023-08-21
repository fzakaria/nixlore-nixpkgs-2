From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-rebuild: Add list-generations
Date: Mon, 21 Aug 2023 07:08:32 +0000
Message-ID: <250501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250501
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add new option `nixos-rebuild list-generations`. It will show an output like
```
$ nixos-rebuild list-generations
Generation      Build-date               NixOS version           Kernel  Configuration Revision                    Specialisations
52   (current)  Fri 2023-08-18 08:17:27  23.11.20230817.0f46300  6.4.10  448160aeccf6a7184bd8a84290d527819f1c552c  *
51              Mon 2023-08-07 17:56:41  23.11.20230807.31b1eed  6.4.8   99ef480007ca51e3d440aa4fa6558178d63f9c42  *
```
or in a more machine readable format with `--json`:
```json
[
  {
    "generation": 52,
    "date": "2023-08-18T06:17:27Z",
    "nixosVersion": "23.11.20230817.0f46300",
    "kernelVersion": "6.4.10",
    "configurationRevision": "448160aeccf6a7184bd8a84290d527819f1c552c",
    "specialisations": [
      "*"
    ],
    "current": true
  },
  {
    "generation": 51,
    "date": "2023-08-07T15:56:41Z",
    "nixosVersion": "23.11.20230807.31b1eed",
    "kernelVersion": "6.4.8",
    "configurationRevision": "99ef480007ca51e3d440aa4fa6558178d63f9c42",
    "specialisations": [
      "*"
    ],
    "current": false
  }
]
```
## Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

This is actually the first commit of https://github.com/NixOS/nixpkgs/pull/105910 because it does not really make sense to couple the two changes into one single merge-request and so this is hopefully easier to review. I am sorry for doing it like this in the first place :see_no_evil:

@Mic92 @SuperSandro2000 and @xaverdh already had a first look at the combined merge request a while ago, hopefully it is easier now to review this one change that is also not as critical as the second part.

What is missing that anyone would like to have in the overview?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250501
base-commit: a1635b38216d7b04ee86aca6f1e43f7fe2da43bc
