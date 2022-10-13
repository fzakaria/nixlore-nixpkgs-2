From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pynitrokey: fix build and update to 0.4.31
Date: Thu, 13 Oct 2022 14:11:03 +0000
Message-ID: <195816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195816
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Got my Nitrokey 3 today but wasn't able to build `pynitrokey`:
```
ERROR: Could not find a version that satisfies the requirement protobuf<4.0.0,>=3.17.3 (from nrfutil) (from versions: none)
ERROR: No matching distribution found for protobuf<4.0.0,>=3.17.3
```
Updated `pynitrokey` to the latest release and updated its dependencies.

-------------------

Changelog for `pynitrokey`:
https://github.com/Nitrokey/pynitrokey/releases/tag/v0.4.28.nitrokey ([changes](https://github.com/Nitrokey/pynitrokey/compare/v0.4.27.nitrokey...v0.4.28.nitrokey))
https://github.com/Nitrokey/pynitrokey/releases/tag/v0.4.29.nitrokey ([changes](https://github.com/Nitrokey/pynitrokey/compare/v0.4.28.nitrokey...v0.4.29.nitrokey))
https://github.com/Nitrokey/pynitrokey/releases/tag/v0.4.30.nitrokey ([changes](https://github.com/Nitrokey/pynitrokey/compare/v0.4.29.nitrokey...v0.4.30.nitrokey))
https://github.com/Nitrokey/pynitrokey/releases/tag/v0.4.31.nitrokey ([changes](https://github.com/Nitrokey/pynitrokey/compare/v0.4.30.nitrokey...v0.4.31.nitrokey))

new dependency with 0.4.31: https://github.com/jlusiardi/tlv8_python

-------------------

Now pynitropy works:
```
$ ./result/bin/nitropy list
Command line tool to interact with Nitrokey devices 0.4.31
:: 'Nitrokey FIDO2' keys
:: 'Nitrokey Start' keys:
:: 'Nitrokey 3' keys
/dev/hidraw1: Nitrokey 3 ....

$ ./result/bin/nitropy nk3 rng
Command line tool to interact with Nitrokey devices 0.4.31
32d098b4d27ab74f217864d67a583bed31560f28b3bf755a5....

./result/bin/nitropy nk3 test
Command line tool to interact with Nitrokey devices 0.4.31
Found 1 Nitrokey 3 device(s):
- Nitrokey 3 at /dev/hidraw1

Running tests for Nitrokey 3 at /dev/hidraw1

[1/3]	uuid     	UUID query              	SUCCESS  	....
[2/3]	version  	Firmware version query  	SUCCESS  	v1.2.2
Please press the touch button on the device ...
Please press the touch button on the device ...
[3/3]	fido2    	FIDO2                   	SUCCESS  	

3 tests, 3 successful, 0 skipped, 0 failed

Summary: 1 device(s) tested, 1 successful, 0 failed
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195816
base-commit: ebf35c6614d154bb6b770d16a1ae1884fac0476d
