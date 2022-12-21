From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Wed, 21 Dec 2022 18:20:56 +0000
Message-ID: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A roadblock for bumping the aarch64-linux GCC version is https://github.com/NixOS/nixpkgs/pull/167726#issuecomment-1288152384, or simply #36947. A proper fix would then be ~to add an extra stage5 to build glibc against the newer GCC.~

But, what if the bootstrap version of `libgcc_s.so` is recent enough? This PR therefore does the following:

1. Bump the GCC version to 12.
   Observe that `icu` does not build at this time.
2. `nix build -f ./pkgs/stdenv/linux/make-bootstrap-tools.nix bootstrapFiles`
   The bootstrap files build successfully.
3. Upload and use the new bootstrap files.
   Observe that `icu`, `dejagnu` and `protobuf` now build successfully.
```shell
$ nix hash file /nix/store/5vj209irqzvmzajsnj9wam1mcnrsk7ml-bootstrap-tools.tar.xz
sha256-aJvtsWeuQHbb14BGZ2EiOKzjQn46h3x3duuPEawG0eE=
$ nix hash file /nix/store/w39cbankzyc8fs5mdlikwndi3a3kgzaz-busybox
sha256-jtAPxLmSw6CoU3/CPZzZg4Q8h61EDfbz5yZXJV1cOm4=
```
Closes #108305.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207135
base-commit: e5fb0c0c7236189f651dc607043592b405676617
