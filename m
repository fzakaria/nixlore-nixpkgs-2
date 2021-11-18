From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Thu, 18 Nov 2021 07:51:56 +0000
Message-ID: <146467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

PAM file contents are critical for system security, and verifying their contents with a reasonable configuration can go a long way towards avoiding syntax or semantic errors.

Based on the work mostly by @Artturin in #145574, and inspired by @Xe's [The Surreal Horror of PAM](https://www.youtube.com/watch?v=INjCiHUIjgg).

###### Current approach

(Thanks for the tips, @Artturin and @thiagokokada!):

1. Read a file into a Python `set`.
2. Verify that all the expected functional lines are there. Ensures that changes to any of the existing lines require changing the test, making any breakage much more visible.
3. Verify that all the rest of the lines are non-functional, that is, either a comment line or empty. Ensures that additions to the file isn't overlooked.
4. (TBD): Concatenate tests for each of the relevant files, and include the filename in the error message.

This approach makes TDD easy (change the expected lines, see the test fail, then change the production code), and should make any breakage really easy to spot.

###### Questions

- [ ] How do you like the current approach?
- [ ] Is this sufficiently granular? That is, would you rather have separate tests for each of the conditionals in `nixos/modules/security/pam.nix` instead of one per `/etc/pam.d/*` file? This would make it harder to verify that there are no unexpected functional lines in the files. A hybrid approach which verifies the default contents and checks how the output differs based on various settings could work, but could also end up being fairly complex.
- [ ] Should I verify that the lines occur in a specific sequence? That is, does PAM care about the sequence?
- [ ] Is this sufficiently complete? I might need more than one configuration to test all the possible PAM file contents.

@mkg20001 @ju1m You've both done some non-trivial changes to pam.nix relatively recently. What do you think of the above/the work so far?

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file)) *N/A*
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage) *N/A*
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`) *N/A*
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146467
base-commit: 9c191ebcdfe917043195c54ab6ae8e934434fe7b
