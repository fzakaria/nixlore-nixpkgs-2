From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/matrix-appservice-irc: wait for postgres to start
Date: Fri, 24 Jun 2022 06:54:06 +0000
Message-ID: <178838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178838
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And fix the NixOS Test.
```
nixos-test-driver-matrix-appservice-irc> building '/nix/store/ggdlr0lh10fiqdbqambd528vc34qqs22-nixos-test-driver-matrix-appservice-irc.drv'
nixos-test-driver-matrix-appservice-irc> testScriptWithTypes:59: error: Argument 1 to "copy_from_host" of "Machine" has
nixos-test-driver-matrix-appservice-irc> incompatible type "Path"; expected "str"
nixos-test-driver-matrix-appservice-irc>             pathlib.Path(os.environ.get("out", os.getcwd())) / "registrati...
nixos-test-driver-matrix-appservice-irc>             ^
nixos-test-driver-matrix-appservice-irc> testScriptWithTypes:59: error: Name "os" is not defined
nixos-test-driver-matrix-appservice-irc>             pathlib.Path(os.environ.get("out", os.getcwd())) / "registrati...
nixos-test-driver-matrix-appservice-irc>                          ^
nixos-test-driver-matrix-appservice-irc> Found 2 errors in 1 file (checked 1 source file)
```
Closes: #178692

###### Description of changes

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/178838
base-commit: 3b8cba680e838d158375ea86e10605902e95a645
