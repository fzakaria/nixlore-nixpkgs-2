From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pantheon.elementary-greeter: actually fix the crash
Date: Sun, 13 Feb 2022 03:01:36 +0000
Message-ID: <159732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159732
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #151609

~~So far this is testing propose only. While we are still waiting response from upstream, I am going to use this patch daily until the next Pantheon update happens and if there is still no response,~~ I will do it downstream and revisit it on 6 -> 7 bump.

cc @OPNA2608

Also cc some people in #140513, sorry for almost forgetting that issue...
@davidarmstronglewis @yellowgh0st

---

The crash is currently 100% reproducible for me with strictly the following steps:

1.

> 2a376bb3dadf65750dad00b79c315f96b90b90c9 dropped the previous patch (which simply revert the bad commit with the cost of dropping support for accent color for login check)
```
$ rm -rf nixos.qcow2
$ nix run github:bobby285271/test-pantheon --override-input nixpkgs github:NixOS/nixpkgs/2a376bb3dadf65750dad00b79c315f96b90b90c9
```
2. Login with password `test`, change accent color to io.elementary.stylesheet.mint
3. In VM, Shut Down -> Restart
4. See crash

And to test the fix
```
$ nix run github:bobby285271/test-pantheon --override-input nixpkgs github:NixOS/nixpkgs/f29955df819d176e269725557876fca38ecf10d7
```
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/159732
base-commit: 2748bcc6d8d8c3b9bce342b839ea9f00497a6f8c
