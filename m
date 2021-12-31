From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update of all Jitsi Meet components
Date: Fri, 31 Dec 2021 05:31:36 +0000
Message-ID: <152877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152877
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Two new stable versions of all the Jitsi Meet components were released by upstream in early December: https://download.jitsi.org/stable/

Automatic update PRs were generated for the first of these releases for the packages that are in Nixpkgs (except Jibri): https://github.com/NixOS/nixpkgs/pull/149267, https://github.com/NixOS/nixpkgs/pull/149269, https://github.com/NixOS/nixpkgs/pull/149592, https://github.com/NixOS/nixpkgs/pull/149597. There are not yet PRs for the second release (on December 10th, the latest updates), nor for the new version of Jibri. These are the updates included in this PR, bringing all Jitsi Meet components in Nixpkgs to their latest stable versions.

###### Things done

I deployed Jitsi Meet using the branch for this PR and did basic testing without any problems. I also successfully built `nixos/tests/jitsi-meet.nix` and `nixos/tests/jibri.nix` using the updated components. The jibri test initially failed, and I determined that this was because the wording of a log message used in the test had changed in the newer version. Once the test was updated to reflect the new wording of the log message https://github.com/NixOS/nixpkgs/commit/ea0276523a26f661d7f783f7d036d113cc6e1d5e, it completed successfully.

In reviewing some of the changes that were made to the Jitsi Meet components in these new releases, I noticed that the most significant feature that has been added is support for Breakout Rooms. However, this feature is not enabled by default, and it appears as though to do so will require modifications to the module for Jitsi Meet (and possibly others, I haven't confirmed). Those modifications are not included in this PR, though if anyone is interested more info is available here: https://community.jitsi.org/t/new-feature-breakout-rooms-how-to-enable/108918

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152877
base-commit: 8dd46a932cb7abde67913dba45dce627165a0433
