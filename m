From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flexget: pin transmission-rpc version to fix compatibility issue
Date: Wed, 05 Apr 2023 22:02:02 +0000
Message-ID: <224885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224885
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Flexget's Transmission plugin does not support transmission-rpc 4.x which is now the version provided in pythonPackages.
```
Apr 05 23:05:00 smol flexget[1947619]: 2023-04-05 23:05:00 CRITICAL task          xxxxxx BUG: Unhandled error in plugin transmission: 'Torrent' object has no attribute 'totalSize'
Apr 05 23:05:00 smol flexget[1947619]: Traceback (most recent call last):
[...]
Apr 05 23:05:00 smol flexget[1947619]:   File "/nix/store/wif7z86gik8jkp0ab2crhirsq04dp0kx-flexget-3.5.33/lib/python3.10/site-packages/flexget/plugins/clients/transmission.py", line 454, in on_task_output
Apr 05 23:05:00 smol flexget[1947619]:     total_size = torrent_info.totalSize
Apr 05 23:05:00 smol flexget[1947619]:                  └ <Torrent 2458 "xxxxx">
Apr 05 23:05:00 smol flexget[1947619]: AttributeError: 'Torrent' object has no attribute 'totalSize'
```
See also https://github.com/Flexget/Flexget/issues/3699

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224885
base-commit: 36ef3d4a85419e922dc5edb390f11e8d37da8f20
