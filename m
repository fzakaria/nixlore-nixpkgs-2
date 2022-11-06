From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bats.libraries: reduce output size
Date: Sun, 06 Nov 2022 01:50:16 +0000
Message-ID: <199800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199800
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I was peeking at these to see how bats libraries are structured and noticed a fair number of extraneous files (mainly tests).

@infinisil Sanity check? I wasn't already familiar with how these are structured, so I might be wrong about what's essential. If I'm understanding right, though, it's just the `load.bash` in the root and then (by convention) the `src/*` files that it in turn sources.
```console
# before
$ du -hd0 $(nix-build -A bats.libraries)
140K	/nix/store/sp1hdvm01b6yl4iyvil85qqbj15a0rry-bats-assert-2.0.0
312K	/nix/store/hlbxap6izd16fk15mflq1vv0wsymvld5-bats-file-0.3.0
104K	/nix/store/0mpr9jmcb4k86bx4r0clyy79353n3irm-bats-support-0.3.0

# after
$ du -hd0 $(nix-build -A bats.libraries)
28K	/nix/store/7ms6v8lkcj0z59svi97s3f5vabzhxzz4-bats-assert-2.0.0
44K	/nix/store/v6iwvl00ma6i04025jkhqkamb6kykmhc-bats-file-0.3.0
20K	/nix/store/kkxs3624k5fldwmjn65rdiqx3d6xx2gr-bats-support-0.3.0
```
###### Things done

`nix-build -A bats.tests` is clean; nothing in nixpkgs depends on the bats libraries, so `nixpkgs-review` resulted in no rebuilds.

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199800
base-commit: 7d4c10b963dc6823c490aa01ef677454637e3ea3
