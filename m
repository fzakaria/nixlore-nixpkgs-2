From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 18:44:21 +0000
Message-ID: <205351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

cudaPackages in Nix provides a central place for the CUDA environment in Nix and there has been a migration of relevant packages into that space.  Unfortunately, Nix continues to apply code generation decisions at a local package level and presently those are applied inconsistently.

This change:

- Introduces a single "cudaCapabilities" that applies across a build through `cudaPackages.cudaFlags`
- Makes common conventions (Arch, Names, and Flags) available via `cudaPackages` to package developers
- Provides a simple user override via Nix's `config` to alter compile flags, translating as needed for the packages
- Fixes upstream typos

Examples of flags available following the change:
```
nix-repl> pkgs.cudaPackages.cudaFlags.cudaCapabilities
[ "3.5" "5.0" "5.2" "6.0" "6.1" "7.0" "7.5" "8.0" "8.6" "8.6+PTX" ]

nix-repl> pkgs.cudaPackages.cudaFlags.cudaCapabilitiesCommaString
"3.5,5.0,5.2,6.0,6.1,7.0,7.5,8.0,8.6,8.6+PTX"

nix-repl> pkgs.cudaPackages.cudaFlags.cudaArchNames
[ "Kepler" "Maxwell" "Pascal" "Volta" "Ampere" ]
```
Note: In this PR I've tried to choose flags that represent what Nix does presently and are supported by the toolkit versions. I am not partial to any particular choice here (other than it be consistent across packages) and expect experienced users will override them anyway for their own tradeoffs (support of new hardware or reduced final binary size).  Improvements welcome!

@samuela @NixOS/cuda-maintainers

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
```
$ nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks --arg supportedSystems '[ "aarch64-darwin" "aarch64-linux" "x86_64-linux" "x86_64-darwin"  ]
/nix/store/jy2q5cb9rwmx87jdd611381wmb0cqbj5-nixpkgs-release-checks
$ nix-build --expr 'with (import ./. {}).pkgs; python3.withPackages(ps: with ps; [ jaxlib pytorch tensorflow torchvision ])'
/nix/store/cifn082kdcd5fwxrh55rcnazybmalcvs-python3-3.10.8-env
$ nix-build --expr 'with (import ./. { config = { allowUnfree = true; cudaSupport = true; }; }).pkgs; magma' $EXTRA
/nix/store/h1jssha9fzkcww1xhqpsbynvam4srx5c-magma-2.6.2
$ nix-build --expr 'with (import ./. { config = { allowUnfree = true; cudaSupport = true; }; }).pkgs; python3.withPackages(ps: with ps; [ jaxlib pytorch tensorflow torchvision ])'
/nix/store/p8lk2z3y60zz34ckzza8ag2v390za8qj-python3-3.10.8-env
# mxnet is presently marked as broken but was updated to be consistent
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205351
base-commit: f03bf68ed382ba440629a38a164272ff55b09425
