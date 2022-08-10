From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.05] vim: 8.2.5172 -> 9.0.0115, fix CVE-2022-25{22,71,8{0,1},98}
Date: Wed, 10 Aug 2022 08:27:25 +0000
Message-ID: <185873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185873
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

__Note to all reviewers:__ I know that this sounds scary, but please read the comment below on why I think it's still OK!

Security advisories:
* https://nvd.nist.gov/vuln/detail/CVE-2022-2522
* https://nvd.nist.gov/vuln/detail/CVE-2022-2571
* https://nvd.nist.gov/vuln/detail/CVE-2022-2580
* https://nvd.nist.gov/vuln/detail/CVE-2022-2581
* https://nvd.nist.gov/vuln/detail/CVE-2022-2598

I'm well-aware that this sounds like quite a big change, but:

* Each commit is a new release and a concept like release branches
  doesn't exist, so we cannot expect this to be fixed for 8.x.

* The commit which is tagged as 9.0.0000[1] isn't a breaking change, but
  states:

  >  release version 9.0
  >
  > Problem:    About time to release Vim 9.0.
  > Solution:   Update the version number everywhere.

  In other words, the big changes happened before. In fact, 8.2.5172 is
  the commit right before 9.0 and because 9.0 isn't a breaking commit,
  but only contains a changed release note, we technically have vim9
  already on 22.05.

[1] https://github.com/vim/vim/commit/eb49041875118be5fe60f07750c7c86cb26dccef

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
GitHub: https://github.com/NixOS/nixpkgs/pull/185873
base-commit: 6bf43d6f40c3c2eb369aa510658ad9a5e531b103
