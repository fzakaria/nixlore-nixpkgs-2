From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 27 Nov 2021 02:37:33 +0000
Message-ID: <147559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147559
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is ready for reviews.

###### Motivation for this change
As [proposed in a past comment](https://github.com/NixOS/nixpkgs/pull/138742#issuecomment-928072755), this PR changes the `syncoid.service` so that it uses `DynamicUser=`.

This move to `DynamicUser=` should  safely allow (to the best of my knowledge, but please double check) to send the same dataset to multiple targets.

###### Things done
- [X] nixos/syncoid: set `TZ` envvar
- [X] nixos/syncoid: allow `@timer` syscalls
- [X] nixos/syncoid: add `destroy` to `localTargetAllow`'s default
- [X] nixos/syncoid: innocuous cleanups
- [X] nixos/syncoid: use `DynamicUser=`
  - [X] If `nftables` is enabled, the set `@nixos-syncoid-uids` can be used for UID-based dynamic egress filtering of the SSH connections. `ExecStartPre=` (resp. `ExecStopPost=`) will add (resp. remove) in that set the dynamic UID of the `syncoid` process so that it can be used with something like: `networking.nftables.ruleset = "table inet filter { chain output-net { skuid @nixos-syncoid-uids meta l4proto tcp accept } }";`
  - [X] ~`ssh` is hacked using `BindReadOnlyPaths=` to workaround a bug in `bash`'s own `malloc` implementation https://github.com/NixOS/nixpkgs/pull/146463#issuecomment-972998908 , this could be removed after 2ef62520d12591c7639bd293a6defed422b43936 has hit `master`.~
- [X] nixos/sanoid: add utilities useful to `syncoid`: make `mbuffer` and `lzop` findable over `ssh`.
- [X] Test sending in parallel a dataset to two different targets.
- [X] Add support for [LoadCredentialEncrypted=](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH).

- Built on platform(s)
  - [X] x86_64-linux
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
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147559
base-commit: 90326adef488d63ea705ed899007a41c1d32921f
