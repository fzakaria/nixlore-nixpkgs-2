From: "oldaccountdeadname" <oldaccountdeadname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] skypeforlinux: 8.75.0.140 -> 8.77.0.97
Date: Mon, 08 Nov 2021 18:10:27 +0000
Message-ID: <145094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145094
X-GitHub-Login: oldaccountdeadname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the SHA and version update, an extra required dependency on
libxshmfence is added.

###### Motivation for this change
Skype had one of those irritating "needlessly change the UI but keep everything else identical" updates, which is integrated into master. I've cherry-picked and fixed a bit of the updating commit in master, as it's probably not a good idea to let nixos fall *too* far behind on upstream. I don't believe that this is the latest version, but it's pretty close.

###### Things done
It's just one commit, so see the diff.
+ updated the verison
+ updated the sha
+ added a required runtime dep

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] [N/A] aarch64-linux
  - [ ] [N/A] x86_64-darwin
  - [ ] [N/A] aarch64-darwin
- [ ] [N/A] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` (nothing depends on this)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] [not major/breaking] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] [not significant] (Module updates) Added a release notes entry if the change is significant
  - [ ] [not a new nixos module] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

@PanAeon @jraygauthier, it looks like y'all are marked as the maintainers - happy to update for feedback you or anyone else might have!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145094
base-commit: e74894146a42ba552ebafa19ab2d1df7ccbc1738
