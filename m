From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tor-browser-bundle-bin: 11.0.7 -> 11.0.9
Date: Sun, 20 Mar 2022 12:05:45 +0000
Message-ID: <164962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164962
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Package update. It seems it is primarily a bugfix release (Firefox is not updated), but it includes an openssl update to 1.1.1n, which has severity HIGH.

  * [TBB Announcement](https://blog.torproject.org/new-release-tor-browser-1109/):
    > This releases fixes bug tor-browser#40802 which caused some users to be unable to access client authorized onion services.
    > 
    > We use the opportunity as well to update various other components of Tor Browser:
    > 
    > * OpenSSL 1.1.1n
    > 
    > We also switch to the latest Go version (1.17.8) for building our Go-related projects.
  * [OpenSSL Announcement](https://mta.openssl.org/pipermail/openssl-announce/2022-March/000216.html):
    > The OpenSSL project team would like to announce the forthcoming release of OpenSSL versions 3.0.2 and 1.1.1n.
    > [...]
    > These are security-fix releases. The highest severity issue fixed in these releases is HIGH:

Therefore:
* Please consider adding the security label
* Please backport to release-21.11 after merging

Thanks!

###### Things done

Building on i686Linux (still) fails due to a dependency (graphene-hardened-malloc), as written [here](https://github.com/NixOS/nixpkgs/pull/163430#issuecomment-1063359956).

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
  ```
  1 package updated:
  tor-browser-bundle-bin (11.0.7 → 11.0.9)
  ...
  1 package built:
  tor-browser-bundle-bin
  ```
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Notify

@matejc (one of the maintainers), @lourkeur (reviewer during last updates)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164962
base-commit: 73a4c4972bd757f5c1b1021de3471da6ed34d032
