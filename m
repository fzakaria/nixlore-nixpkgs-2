From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tsm-client: 8.1.13.3 -> 8.1.14.0
Date: Sat, 12 Mar 2022 14:29:09 +0000
Message-ID: <163847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163847
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This update fixes a denial-of-service vulnerability.

[Links to IBM's "Authorized Program Analysis Report"s (something like release notes) for 8.1.14.x](https://www.ibm.com/support/pages/node/6559268)

[README for 8.1.14.x](https://www.ibm.com/support/pages/node/6561875)

[Security Bulletin](https://www.ibm.com/support/pages/node/6562383) (CVE-2021-35517, CVE-2021-36090)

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- tsm-client
- tsm-client-withGui

###### Manual Tests

Besides the automated tests included in nixpkgs, I also used the new package to upload files to a real TSM server, successfully.

###### Backporting?

As this pull request fixes a denial-of-service vulnerability, it should be backported to NixOS 21.11.  [nixpkgs docs](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches) suggests to "assign label backport <branch> to the original Pull Request[s] and automation should take care...".  Is that possible or should I prepare a separate pull request for `release-21.11`?
For the record: I cherry-picked the commit onto current `release-21.11`, rebuilt the package and use this as well to upload files to a TSM server, successfully.  So I expect this commit to be fit for NixOS 21.11.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163847
base-commit: d701e77a123b54e2bea24d5937f2dc93e6dfec21
