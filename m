From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: Add patch to fix incorrect permissions on samba >= 2.0.5
Date: Fri, 12 Nov 2021 01:25:32 +0000
Message-ID: <145573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145573
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

QEMU's builtin Samba config does not work for current Samba versions (including the one used in nixpkgs), see:

https://lists.gnu.org/archive/html/qemu-devel/2021-02/msg07156.html

Discussion so far (note `lists` -> `mail` in the URL, the old mailing list URL doesn't seem to update any longer):

https://mail.gnu.org/archive/html/qemu-devel/2021-04/msg06741.html

Unfortunately nobody has replied to my patch yet.

I think it makes sense to have this in nixpkgs, because otherwise mounting QEMU-provided Samba shares for Windows VM guests does not work.

We've been using this patch successfully on our company infrastructure for the last 9 months.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

CC from #114064: @bb2020

CC from #94370: @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145573
base-commit: bf346b557b76ffce74167f37752656dede5957f3
