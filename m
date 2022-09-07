From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teleport: 9.1.2 -> 10.2.0
Date: Wed, 07 Sep 2022 16:24:22 +0000
Message-ID: <190152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190152
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Bumped teleport to `10.2.0`

This is a major version bump so it'll need more review, maybe some update notes, might be some changes necessary to the module

https://github.com/gravitational/teleport/blob/master/CHANGELOG.md

https://github.com/gravitational/teleport/blob/master/CHANGELOG.md#breaking-changes

https://github.com/gravitational/teleport/compare/v9.1.2...v10.2.0

---

They removed the header from the repo so it needs to be retained and I copy it relative to the file that wants it

---

The output from rdp now doesn't include the whole target directory which was full of other mess from the build and causing a large amount of awful patching logs

before:
```
λ du -hcd 0 $(readlink -f ./result)
459M	/nix/store/fgax93lc2jmvmcghd859q5byh1n196ba-teleport-rdpclient
459M	total
```
`--check` output: `error: derivation '/nix/store/jnjd2m03d9mxgvp68jwqh9cg3yazzqz4-teleport-rdpclient.drv' may not be deterministic: output '/nix/store/fgax93lc2jmvmcghd859q5byh1n196ba-teleport-rdpclient' differs`

after:
```
λ du -hcd 0 $(readlink -f ./result)
27M	/nix/store/43fipf3s98kf11y3rqlpahbp9a4payl4-teleport-rdpclient
27M	total
```
`--check` output: all good

---

I also fully move the tsh cli to the client output and symlink rather than having two copies

Dropped the roletester since it doesn't exist anymore

I made some changes to the LDFLAGS import stuff to make it less crazy

Assuming it's additive it's a lot cleaner. If it isn't then it'll need further splitting out for linux & darwin

Built fine and nixos tests worked but it will need some proper testing

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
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
GitHub: https://github.com/NixOS/nixpkgs/pull/190152
base-commit: 37102db7a3a1cea307b1e576c26e86819f639f8a
