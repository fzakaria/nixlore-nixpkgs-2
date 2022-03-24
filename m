From: "5aaee9" <5aaee9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] teleport: fix exec srv command not found
Date: Thu, 24 Mar 2022 09:56:54 +0000
Message-ID: <165588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165588
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Exec commands using teleport will result command not found because it's hardcoded PATH env.

This patch add `/run/current-system/sw/bin` to default run path

Before Patch
```bash
ssh root@somehost.teleport -- whoami
fish: Unknown command: mktemp
/nix/store/yyxfq3pmbp5i4dk143p4m517avri3fhk-fish-3.4.0/share/fish/functions/psub.fish (line 1):
mktemp $tmpdir/.psub.XXXXXXXXXX
^
in command substitution
	called on line 37 of file /nix/store/yyxfq3pmbp5i4dk143p4m517avri3fhk-fish-3.4.0/share/fish/functions/psub.fish
in function 'psub'
	called on line 1 of file -
in command substitution
	called on line 1 of file -
from sourcing file -
	called on line 12 of file /etc/fish/config.fish
from sourcing file /etc/fish/config.fish
	called on line 43 of file /nix/store/yyxfq3pmbp5i4dk143p4m517avri3fhk-fish-3.4.0/etc/fish/config.fish
from sourcing file /nix/store/yyxfq3pmbp5i4dk143p4m517avri3fhk-fish-3.4.0/etc/fish/config.fish
	called during startup
/nix/store/yyxfq3pmbp5i4dk143p4m517avri3fhk-fish-3.4.0/share/fish/functions/psub.fish (line 37): Unknown command
        set filename (mktemp $tmpdir/.psub.XXXXXXXXXX)
                     ^
in function 'psub'
	called on line 1 of file -
in command substitution
	called on line 1 of file -
from sourcing file -
	called on line 12 of file /etc/fish/config.fish
from sourcing file /etc/fish/config.fish
	called on line 43 of file /nix/store/yyxfq3pmbp5i4dk143p4m517avri3fhk-fish-3.4.0/etc/fish/config.fish
from sourcing file /nix/store/yyxfq3pmbp5i4dk143p4m517avri3fhk-fish-3.4.0/etc/fish/config.fish
	called during startup
fish: Unknown command: whoami
```
After this patch
```
ssh root@somehost.teleport -- whoami
root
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165588
base-commit: 7ba956b497b851fc8e247be731b176328f292a91
