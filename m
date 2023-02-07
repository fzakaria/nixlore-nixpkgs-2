From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Tue, 07 Feb 2023 11:49:33 +0000
Message-ID: <215109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215109
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

**In Brief:**

* Add package to install GnuPG 2.2.41 and libgcrypt 1.8.10 both listed as the official Long Term Support (LTS) versions on the GnuPG project's [download page](https://www.gnupg.org/download/index.html)
* Add `gnupg-lts` and `libgcrypt-tls` package names
* Make `gnupg-lts` depend on `libgcrypt-tls`
* Refactor shared code between 22.nix and 23.nix into common.nix

ℹ️ Updating libgcrypt from 1.5.x to 1.8.x seemed okay to me as I did not quickly find any packages depending on it.

**In Detail:**

The latest change of the GnuPG package (see PR #207071) has been met with both acclaim and some uncertainty.
Folks were uncertain whether NixOS should only provide the latest version or additionally offer an LTS version. The GnuPG 2.2.27 package was was replaced by the GnuPG 2.3.3 package (see 1ee8f771320b45651d21e4cdbf15141e1c143887).

A quick investigation shows that several distributions chose the GnuPG LTS version as the default (see [my comment on #207071](https://github.com/NixOS/nixpkgs/pull/207071#issuecomment-1382567197)).

[@mweinelt's comment](https://github.com/NixOS/nixpkgs/pull/207071#issuecomment-1420051633) mentioning _"some interoperability concerns voiced on the [distributions@](https://lore.kernel.org/distributions/F30D6590-3E0C-4865-A944-7DE118A619CF@gentoo.org/T/#u) list, where gnugp with 2.4.0 is incompatible with openpgp implementations following the proposed(?) IETF standard [see [draft-ietf-openpgp-crypto-refresh](https://datatracker.ietf.org/doc/draft-ietf-openpgp-crypto-refresh/)]"_ inspired me to try and (re-)introduce an LTS version of GnuPG and libgcrypt, the result of which is this PR.

✅ ~~**👋 Call for help:**~~

~~Folks familiar with both or either of the packages, please chime in with additional context that may have been lost and whether the patches that are commented out can be removed or need to be updated.~~

~~Until the above call for help has been resolved I believe this PR should continue to be a draft.~~

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215109
base-commit: e4e91c61b21c3bc0d3dc83f9dec0cea8eef14ceb
