From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging] go: upgrade bootstrap to 1.18
Date: Wed, 05 Jul 2023 21:46:15 +0000
Message-ID: <241776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241776
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Current 1.16/1.17 bootstrapping dates to at least before
```
3cc18bf48940 (zowoq 2022-10-01 13:01:18 +1000  20)   goBootstrap = buildPackages.callPackage ./bootstrap117.nix { };
```
Changes vulnix entries from:
```
/nix/store/mlwdpc0q6bzpaw58hb8pbliwqzphpd7k-go-1.17.13-linux-amd64-bootstrap.drv
CVE                                                CVSSv3
https://nvd.nist.gov/vuln/detail/CVE-2023-24538    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-24540    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-29402    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-29404    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-29405    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-29403    7.8
https://nvd.nist.gov/vuln/detail/CVE-2022-2879     7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-2880     7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-27664    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41715    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41716    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41720    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41722    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41723    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41724    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41725    7.5
https://nvd.nist.gov/vuln/detail/CVE-2023-24534    7.5
https://nvd.nist.gov/vuln/detail/CVE-2023-24536    7.5
https://nvd.nist.gov/vuln/detail/CVE-2023-24537    7.5
https://nvd.nist.gov/vuln/detail/CVE-2023-24539    7.3
https://nvd.nist.gov/vuln/detail/CVE-2023-29400    7.3
https://nvd.nist.gov/vuln/detail/CVE-2022-41717    5.3
https://nvd.nist.gov/vuln/detail/CVE-2023-24532    5.3
```
```
/nix/store/5cp8vadr1pjn7im6wmbh50av592ljh1s-go-1.18.10-linux-amd64-bootstrap.drv
CVE                                                CVSSv3
https://nvd.nist.gov/vuln/detail/CVE-2023-24538    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-24540    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-29402    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-29404    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-29405    9.8
https://nvd.nist.gov/vuln/detail/CVE-2023-29403    7.8
https://nvd.nist.gov/vuln/detail/CVE-2022-41722    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41723    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41724    7.5
https://nvd.nist.gov/vuln/detail/CVE-2022-41725    7.5
https://nvd.nist.gov/vuln/detail/CVE-2023-24534    7.5
https://nvd.nist.gov/vuln/detail/CVE-2023-24536    7.5
https://nvd.nist.gov/vuln/detail/CVE-2023-24537    7.5
https://nvd.nist.gov/vuln/detail/CVE-2023-24539    7.3
https://nvd.nist.gov/vuln/detail/CVE-2023-29400    7.3
https://nvd.nist.gov/vuln/detail/CVE-2023-24532    5.3
```
Addresses
```
7,12d6
< https://nvd.nist.gov/vuln/detail/CVE-2022-2879     7.5
< https://nvd.nist.gov/vuln/detail/CVE-2022-2880     7.5
< https://nvd.nist.gov/vuln/detail/CVE-2022-27664    7.5
< https://nvd.nist.gov/vuln/detail/CVE-2022-41715    7.5
< https://nvd.nist.gov/vuln/detail/CVE-2022-41716    7.5
< https://nvd.nist.gov/vuln/detail/CVE-2022-41720    7.5
22d15
< https://nvd.nist.gov/vuln/detail/CVE-2022-41717    5.3
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241776
base-commit: d507f1d4a666c3b7adb8baf057e7354795c275e0
