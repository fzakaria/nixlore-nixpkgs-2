From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 02 Dec 2022 23:31:57 +0000
Message-ID: <204198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes https://github.com/NixOS/nixpkgs/issues/15930

* [x] Merge Derivations
* [x] Refactor build flags
* [x] Reach build input conformance
* [x] Reach configureFlags conformance
* [x] Outputs conformance
* [x] Build/Install script conformance
* [x] ffmpeg_5 conformance
* [x] config.h conformance
* [x] Make headless variant work
* [x] Define "minimal", "headless" and "full"
  * [x] Should "full" have a lib output? It shouldn't be depended upon in Nixpkgs.
* [x] Remove asserts.
* [x] Ensure our we don't explicitly disable ffmpeg features that were implicitly enabled before (how?)
  * [x] Configure report
  * [x] Compare `-formats`, `pix_fmts`, etc.
* [x] Unify variants
  * [x] Multi-output
  * [x] Things not in ffmpeg-full
* [x] Untangle flags and dependencies
  * [x] Figure out to which flags the rest of the buildInputs belong
* [x] Cleanup
  * [x] Move code comments from dependencies to `with` flags
  * [x] Why `configurePlatforms = []`?
  * [x] Is the postFixup thingy still necessary?
* [x] Meta cleanup
  * [x] Make Licenses respond to flags
  * [x] Put maintainers back
* [ ] Compare closure sizes
* [x] Verify that cross-compilation still works
* [x] Do we want our rtmpdump or the one built in?

Wants:

* [ ] Put Darwin frameworks behind finer flags
* [ ] Restore commented flags
* [ ] Cleanup

Differences:

* headless variant's pname now reflects the variant
* Non-full variants have full's features explicitly disabled
* Avresample is disabled/removed
* nv-codec-headers are only included when necessary
* Implicitly enabled features are now explicitly enabled

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204198
base-commit: c7475c80e109b480894d641bc781a024628ec34d
