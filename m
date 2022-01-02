From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Sun, 02 Jan 2022 20:38:22 +0000
Message-ID: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I want a working implementation of fake background

###### Things done

The build fails with
```
; nix build .#python3Packages.fake-background-webcam
def-matcher: command not found
warning: Git tree '/home/me/src/nixpkgs' is dirty
error: builder for '/nix/store/a2ggdkgzyjjj5pbr8apxnpv28sf6g64z-python3.9-cmapy-0.6.6.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'cmapy-0.6.6.dist-info/top_level.txt'
       > adding 'cmapy-0.6.6.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/cmapy-0.6.6/dist /build/cmapy-0.6.6
       > Processing ./cmapy-0.6.6-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement opencv>=3.3 (from cmapy) (from versions: none)
       > ERROR: No matching distribution found for opencv>=3.3
       For full logs, run 'nix log /nix/store/a2ggdkgzyjjj5pbr8apxnpv28sf6g64z-python3.9-cmapy-0.6.6.drv'.
error: 1 dependencies of derivation '/nix/store/hny98vdm4a7ls2p41v59vn3qs6dlpcrq-fake-background-webcam-unstable-2021-11-28.drv' failed to build
```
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153255
base-commit: 3b5b5c19c01d477ec64071572072a8147a7392a1
