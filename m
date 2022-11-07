From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Draft: cargo-deb: 1.30.0 -> 1.41.0
Date: Mon, 07 Nov 2022 12:34:26 +0000
Message-ID: <200019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200019
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

* Updated to current version `1.41.0`
* The project has been moved from https://github.com/mmstick/cargo-deb to https://github.com/kornelski/cargo-deb
* New `nativeBuildInput` `dpkg` was added

## TODO

- [ ] Test fails with
```
dpkg-shlibdeps: error: no dependency information found for /nix/store/ynn1by1qdl16q6qwwh2h7zkgrn36c6i8-glibc-2.35-163/lib/libgcc_s.so.1 (used by /tmp/nix-build-cargo-deb-1.41.0.drv-0/source/target/x86_64-unknown-linux-gnu/release/deps/cargo_deb-240611d9afdc3838)
Hint: check if the library actually comes from a package.
```
[`dpkg-shlibdeps`](https://www.man7.org/linux/man-pages/man1/dpkg-shlibdeps.1.html) tries to find Debian packages for the shared libraries a binary links against. I think this fails since Nix uses different paths for shared libraries. I'm not sure if this can be fixed at all. At this point I'm stuck and am not sure how to continue fixing this package...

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

ZHF: #199919

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200019
base-commit: 9b1a64618b792d48eaf96acd692b276cecf5872c
