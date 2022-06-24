From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: change allowedRequisites default from null to []
Date: Fri, 24 Jun 2022 05:46:34 +0000
Message-ID: <178831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178831
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not ready to be merged yet!

Writing the one-line commit for this PR was the easy part.  The hard part is making sure I don't break nixpkgs eval for a ton of people.  I will undraftify this when I have made sure, and explain the process (which will be mostly
[this](https://github.com/NixOS/nixpkgs/pull/177326#issuecomment-1162917423)) once I have done so.

This draft PR is mainly a way of putting this task on my nixpkgs to-do list.  However comments are welcome, including comments that say "this is a dumb idea".

###### Description of changes

As originally suggested in #177326, and as further encouraged [here](https://github.com/NixOS/nixpkgs/pull/177326#issuecomment-1162917423), this commit changes the default `allowedRequisites` of `fetchgit` from `null` (any requisites allowed) to `[]` (no requisites allowed unless overridden).

###### Commit Message
```
fetchgit: change allowedRequisites default from null to []

If this commit broke eval for your package:

1. I apologize!

2. Please try adding `allowedRequisites=null` to your fetcher.

3. If (2) does not work, do not hesitate to revert this commit and
   ping @a-m-joseph to let me know I need to investigate.
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178831
base-commit: b731803e950b97b9dbd3c80c9baa84e466d19787
