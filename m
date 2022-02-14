From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost: use clang 7 for versions older than 1.6.9
Date: Mon, 14 Feb 2022 10:19:30 +0000
Message-ID: <159969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159969
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Older versions of boost don't build with newer versions of clang
(see #85156), and the default clang version on x86_64-darwin is now
new enough that these older versions of boost no longer build.

###### Motivation for this change

Unfortunately I have to deal with software that relies on `boost159`. I tried overriding locally, but IIUC it is not possible with the current structure of the boost packages.
```
❯ nix-build -E 'let pkgs = import ./. { system = "x86_64-darwin"; }; in pkgs.boost159.override { stdenv = pkgs.clang7Stdenv; }'
error: assertion '(with lib; (((toolset == "clang") && (! (versionOlder (stdenv).cc.version "8.0.0"))) -> (! (versionOlder version "1.69"))))' failed
```
This change provides a stdenv that allows the package to build, and allows the stdenv to be overridden.

There's possibly a trade-off here. If someone's using these old versions of boost, they will benefit from being cached on hydra. However, it might come as a surprise to consumers that the compiler version of boost is not the same as the default compiler version and I don't know if it's safe to mix and match C++ compilers like this. The other way I can think of to work around the assertion preventing overriding is to use `meta.broken` instead, which would also prevent hydra builds.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin (via rosetta)
    - [ ] boost155 - not supported
    - [x] boost159
    - [x] boost160
    - [x] boost165
    - [ ] boost166 - failed
    - [ ] boost168 - failed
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
GitHub: https://github.com/NixOS/nixpkgs/pull/159969
base-commit: 879495ed009a724f0db5609a79c8e4d08d7d2611
