From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 02:20:13 +0000
Message-ID: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`lld` supports specifying the linker flavor with `-flavor` however this must be the first argument passed. This PR updates `bintools-wrapper`'d `ld-wrapper` to hoist `-flavor` before `NIX_LDFLAGS_BEFORE`/`extraBefore` when passed as the first argument to the wrapped linker.

---

Note: I'm pretty sure this patch does not interact correctly with `cc-wrapper`'s use of `ld-wrapper`; IIUC `cc-wrapper` [will handle `NIX_LDFLAGS_BEFORE` in lieu of `ld-wrapper`](https://github.com/NixOS/nixpkgs/blob/8fb30f6066a87a91c21241f1993a26ff57005486/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L183-L197) which makes it so that we cannot distinguish between "injected" linker args and pre-existing linker args within `ld-wrapper`.

For the use case that prompted this PR (#231951) this isn't an issue (we were only trying to work around linker hardening flags which always get handled by `linker-wrapper` I believe) but this still seems like something we should fix.

If we're okay "incorrectly" hoisting `-flavor` (i.e. when not passed as the first argument) then having `link-wrapper` scan `params` would be an easy fix for this.

I'm still waiting for stuff to rebuild locally so I can test this; marking this PR as a draft for now.

---

cc @RaitoBezarius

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231960
base-commit: 50d7d6fe560a182b6bfa9b0b60731d1b5712ee65
