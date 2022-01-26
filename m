From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sox: 14.4.2 -> unstable-2021-05-09
Date: Wed, 26 Jan 2022 01:37:17 +0000
Message-ID: <156794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156794
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2019-8357
https://nvd.nist.gov/vuln/detail/CVE-2019-8356
https://nvd.nist.gov/vuln/detail/CVE-2019-8355
https://nvd.nist.gov/vuln/detail/CVE-2019-8354
https://nvd.nist.gov/vuln/detail/CVE-2019-13590
https://nvd.nist.gov/vuln/detail/CVE-2019-1010004
https://nvd.nist.gov/vuln/detail/CVE-2017-18189
https://nvd.nist.gov/vuln/detail/CVE-2017-15642
https://nvd.nist.gov/vuln/detail/CVE-2017-15372
https://nvd.nist.gov/vuln/detail/CVE-2017-15371
https://nvd.nist.gov/vuln/detail/CVE-2017-15370
https://nvd.nist.gov/vuln/detail/CVE-2017-11359
https://nvd.nist.gov/vuln/detail/CVE-2017-11358
https://nvd.nist.gov/vuln/detail/CVE-2017-11332

`sox` hasn't seen a release in many years but there is some barebones maintenance going on in the sourceforge git repo, enough to fix CVEs that get brought up. Judging by the state of the project I'd wager money there's more lurking there and I wouldn't recommend use of `sox` for anything non-trivial.

Rather than just applying numerous patches to fix the above issues as debian is doing (https://sources.debian.org/patches/sox/14.4.2+git20190427-2/) I thought for `master` it would be better to just switch to an "unstable" version which contains all these patches and a few more worrying issues that didn't get CVEs assigned to them.

For stable perhaps the patch route is better as I can't really vouch for any potential behaviour changes from 14.4.2 to this version?

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https:// github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156794
base-commit: 8fd3da81873b6cef33b9267b2dbffb15efa0017c
