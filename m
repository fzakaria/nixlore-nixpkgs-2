From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] abcl: follow up fixes for #223317
Date: Fri, 07 Apr 2023 22:38:14 +0000
Message-ID: <225235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225235
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Some follow up fixes suggested in #223317 after it was merged

Basically changed the update script to use svn and moved some packages from buildInputs to nativeBuildInputs.

The closure size is the same.
```shell
lucasew@riverwood ~/WORKSPACE/nixpkgs 0$ nix build nixpkgs#abcl --json
[{"drvPath":"/nix/store/c6qxm67897mnv9m1giqwcpgb6m789gim-abcl-1.9.1.drv","outputs":{"out":"/nix/store/dsd3ipq642yw48b9fihwvxxq1hjasslj-abcl-1.9.1"},"startTime":0,"stopTime":0}]
lucasew@riverwood ~/WORKSPACE/nixpkgs 0$ nix build .#abcl --json
warning: Git tree '/home/lucasew/WORKSPACE/nixpkgs' is dirty
[{"drvPath":"/nix/store/czz1jl150dj3ih25d403vi5fv5f3h2ij-abcl-1.9.1.drv","outputs":{"out":"/nix/store/46bgm94r5120v8423msjkksyrm1j3hd6-abcl-1.9.1"},"startTime":0,"stopTime":0}]
lucasew@riverwood ~/WORKSPACE/nixpkgs 0$ nix store diff-closures /nix/store/c6qxm67897mnv9m1giqwcpgb6m789gim-abcl-1.9.1.drv /nix/store/czz1jl150dj3ih25d403vi5fv5f3h2ij-abcl-1.9.1.drv
lucasew@riverwood ~/WORKSPACE/nixpkgs 0$ nix store diff-closures /nix/store/dsd3ipq642yw48b9fihwvxxq1hjasslj-abcl-1.9.1 /nix/store/46bgm94r5120v8423msjkksyrm1j3hd6-abcl-1.9.1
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225235
base-commit: 2e7d54cfde8439d391d8b2f7d00701a519103303
