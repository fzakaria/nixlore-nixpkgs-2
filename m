From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.05] git: 2.36.0 -> 2.36.2, fix CVE-2022-29187
Date: Wed, 10 Aug 2022 06:56:54 +0000
Message-ID: <185867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185867
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes
Advisory:
* https://github.com/git/git/security/advisories/GHSA-j342-m5hw-rr3v
* https://nvd.nist.gov/vuln/detail/CVE-2022-29187

Release notes:
* https://lwn.net/ml/git/xmqqczgqmv0f.fsf%40gitster.g/ (2.36.1)
* https://lwn.net/ml/git/xmqqv8s2fefi.fsf%40gitster.g/ (2.36.2 and
  related releases)

Our `master`-branch is not affected by this since we already have
`git-2.37.1` there since dd6f2768b17f7d81ee2398ca7b1cb789534778f2.

Since Nix uses `--git-dir` now for all `git -C` calls in libfetchers,
the entire `.git`-dir detection code-path which originally caused the
series of CVEs is never reached and thus this change is not expected to
break Nix (also, 2.37 with equivalent changes is already on `master` for
a while).

----

Referencing https://github.com/NixOS/nixpkgs/pull/181286 for the related change on `master`.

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185867
base-commit: 6bf43d6f40c3c2eb369aa510658ad9a5e531b103
