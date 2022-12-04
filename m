From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] storcli: 7.2106.00 -> 7.2309.00, perccli: 7.1910.00 -> 7.2110.00
Date: Sun, 04 Dec 2022 12:56:06 +0000
Message-ID: <204473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204473
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Stylistic rewrites, add support for storcli on aarch64-linux.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [X] aarch64-linux (cross-compiled)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  - Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

      2 packages built:

- perccli
- storcli

- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
```console
$ export NIXPKGS_ALLOW_UNFREE=1
$ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
$ nix-build -A perccli
$ ./result/bin/perccli show
CLI Version = 007.2110.0000.0000 Sep 27, 2022
Operating system = Linux 5.15.80
Status Code = 0
Status = Success
Description = None

Number of Controllers = 0
Host Name = XXX
Operating System  = Linux 5.15.80

$ nix-build -A storcli
$ ./result/bin/storcli show
CLI Version = 007.2309.0000.0000 Sep 16, 2022
Operating system = Linux 5.15.80
Status Code = 0
Status = Success
Description = None

Number of Controllers = 0
Host Name = XXX
Operating System  = Linux 5.15.80

$ nix-build -A pkgsCross.aarch64-multiplatform.storcli
$ file -L result/bin/storcli
result/bin/storcli: ELF 64-bit LSB executable, ARM aarch64, version 1 (GNU/Linux), statically linked, for GNU/Linux 3.7.0, BuildID[sha1]=016964ce7937e7b8baf387acb587213bda3cff09, stripped
$ nix-shell -p qemu --run "qemu-aarch64 result/bin/storcli show"
CLI Version = 007.2309.0000.0000 Sep 16, 2022
Operating system = Linux 5.15.80
Status Code = 0
Status = Success
Description = None

Number of Controllers = 0
Host Name = XXX
Operating System  = Linux 5.15.80
```
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204473
base-commit: 49f29b0abcb7b9272fe01f9fc031012a69029d54
