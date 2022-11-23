From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gitlab: 15.4.4 -> 15.6.0
Date: Wed, 23 Nov 2022 15:20:05 +0000
Message-ID: <202541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202541
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://about.gitlab.com/releases/2022/11/22/gitlab-15-6-released/

The pinned git version used by gitaly is too old and became unsupported by gitaly. This PR reverts f94d14899d70150abcf2823e243524397b0c1806.

We still need a solution for the vendored `attr_encrypted` dependency (see https://github.com/NixOS/nixpkgs/pull/197470#issue-1420092301)

Btw: a backport to release-22.05 will require bumping libgit2 to v1.5.0:
```
error: builder for '/nix/store/29a4qpa7z1ls9qc98x91w04xqamsykqd-gitaly-aux-15.6.0.drv' failed with exit code 1;
       last 10 log lines:
       > github.com/ProtonMail/go-crypto/openpgp/ecdh
       > github.com/ProtonMail/go-crypto/openpgp/ecdsa
       > github.com/ProtonMail/go-crypto/openpgp/eddsa
       > github.com/ProtonMail/go-crypto/openpgp/packet
       > github.com/libgit2/git2go/v34
       > github.com/ProtonMail/go-crypto/openpgp
       > # github.com/libgit2/git2go/v34
       > vendor/github.com/libgit2/git2go/v34/Build_system_static.go:12:3: error: #error "Invalid libgit2 version; this git2go supports libgit2 between v1.5.0 and v1.5.0"
       >    12 | # error "Invalid libgit2 version; this git2go supports libgit2 between v1.5.0 and v1.5.0"
       >       |   ^~~~~
       For full logs, run 'nix log /nix/store/29a4qpa7z1ls9qc98x91w04xqamsykqd-gitaly-aux-15.6.0.drv'.
```
Closes #197470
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202541
base-commit: 504c133a1f7995150ea8f8b5eb36082699726140
