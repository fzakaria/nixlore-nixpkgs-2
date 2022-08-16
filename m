From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] krunvm: add support for darwin
Date: Tue, 16 Aug 2022 17:17:26 +0000
Message-ID: <187003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187003
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This pr allows krunvm to build and run on darwin:
```shell
macbookair@macbookair /V/D/nixpkgs (krunvm-darwin)> ./result/bin/krunvm create debian --name debian
Resolving "debian" using unqualified-search registries (/nix/store/cmjp18dcg117hkf0qlv0sxlkbmjbgi01-krunvm-0.2.1/etc/containers/registries.conf)
Trying to pull quay.io/debian:latest...
Trying to pull docker.io/library/debian:latest...
Getting image source signatures
Copying blob 114ba63dd73a done  
Copying config 585393df05 done  
Writing manifest to image destination
Storing signatures
microVM created with name: debian
macbookair@macbookair /V/D/nixpkgs (krunvm-darwin)> ./result/bin/krunvm start debian
root@debian:/# cat /etc/issue
Debian GNU/Linux 11 \n \l

root@debian:/# 
```
Some commands are learned from krunvm homebrew formulae:

- https://github.com/slp/homebrew-krun/blob/master/Formula/buildah.rb
- https://github.com/slp/homebrew-krun/blob/master/Formula/krunvm.rb
- https://github.com/slp/homebrew-krun/blob/master/Formula/libkrun.rb
- https://github.com/slp/homebrew-krun/blob/master/Formula/libkrunfw.rb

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187003
base-commit: da87f771027c5fe2db7d93d4e56197849236dc5a
