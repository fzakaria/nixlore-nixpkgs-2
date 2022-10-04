From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 00:37:59 +0000
Message-ID: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This replaces the `curl-impersonate-bin` package with a from-source build that should work on more than just x86_64-linux

Notes:
  * There is an update script to regenerate deps.nix since it has to be kept up to date with the dependency versions defined in the makefile
  * There is no generic go modules fetcher so I used `(fetchGoModules { ... }).go-modules` to get at the internal fetcher and grab the boringssl deps but still letting curl-impersonate's build process actually do the building
  * The TLS fingerprints all match as they are supposed to and this is verified by the source project's regression tests (which create PCAPs and analyze the TLS client hello in them against known signatures)
  * ~~Theoretically this can build on Darwin, but I haven't tried it and I am not certain ca certs would get picked up correctly~~
    - ~~Edit: It looks like only curl-impersonate-chrome built on Darwin in ofborg and only on aarch64-darwin (due to old sdk on x86_64), and curl-impersonate-ff failed because libtool is missing `-static` on both for some reason~~
    - Edit: Darwin works now yay!
  * I submitted the --enable-static fix upstream in PR lwthiker/curl-impersonate#117 (edit: this has been merged)

cc: @deliciouslytyped @ivan 

Closes #169150

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194310
base-commit: f5c8c3c410b13882cfd0a26d5a576dd01b671973
