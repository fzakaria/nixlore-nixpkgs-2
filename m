From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] satysfi: rewrite with buildDunePackage
Date: Sun, 22 Jan 2023 02:32:31 +0000
Message-ID: <212034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212034
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

While reviewing #210884 I saw this package didn't use `buildDunePackage` I suggested to change but the PR was merged before.

The package build. Both result path before and after this PR have the same files at the same place + It avoid a double copy and also expose the library that was intended to be [public](https://github.com/gfngfn/SATySFi/blob/v0.0.8/src/dune#L3)

New files are:
```
/share/doc/satysfi/CHANGELOG.md
/share/doc/satysfi/LICENSE
/share/doc/satysfi/README-ja.md
/share/doc/satysfi/README.md
```
and folder `/lib/ocaml/4.14.0/site-lib/satysfi` with many `.ml`/`.mli` files.

We can remove the new files with `substituteInPlace src/dune --replace '(public_name satysfi)' ""`

Now that it expose the library should I move it to [ocaml-packages.nix](https://github.com/NixOS/nixpkgs/blob/3fce3e4096e92b4279182c6daa4c51540ff66de7/pkgs/top-level/ocaml-packages.nix#L1635) ?

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/212034
base-commit: 3fce3e4096e92b4279182c6daa4c51540ff66de7
