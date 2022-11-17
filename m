From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs.formats: apply lib.generators.toINIWithGlobalSection with flag
Date: Thu, 17 Nov 2022 00:32:01 +0000
Message-ID: <201569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201569
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is my attempt to wrap `lib.generators.toINIWithGlobalSection` with `pkgs.formats.ini`. I am a relatively new contributor, please give changes a close reading.
```
fmt = pkgs.formats.ini { withGlobalSection = true; }
fmt.generate "foobar.ini" { sections.sec.val = true; globalSection.address = "127.0.0.1"; }
```
produces
```
address=127.0.0.1

[sec]
val=true
```
The `listToValue` functionality is adapted to both `sections` and `globalSection` attributes.
```
fmt = pkgs.formats.ini { listToValue = x: head x; withGlobalSection = true; }
fmt.generate "foobar.ini" { sections.a.b = [ 1 2 ]; globalSection.address = "127.0.0.1"; }
```
produces
```
address=127.0.0.1

[a]
b=1
```
You must include `sections` and `globalSection` attributes just as you would to `lib.generators.toINIWithGlobalSection`.

###### Things done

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201569
base-commit: ebf9fcd06dbcd86536cbd636b4626a32e91ddabb
