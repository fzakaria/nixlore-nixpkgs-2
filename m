From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_qbe:_2021-06-17_=E2=86=92_2021-10-26,_fix_on_darwin?=
Date: Wed, 27 Oct 2021 11:27:05 +0000
Message-ID: <143132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143132
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix check on darwin:
```
...
double.ssa...                                /tmp/qbe.zzzz.s:28:19: error: unexpected token in '.section' directive
.section .note.GNU-stack,"",@progbits
                  ^
[cc fail]
...
mandel.ssa...                                /tmp/qbe.zzzz.s:101:19: error: unexpected token in '.section' directive
.section .note.GNU-stack,"",@progbits
                  ^
[cc fail]
...
2 test(s) failed!
make: *** [Makefile:70: check] Error 2
```

Test passed on linux and darwin:
```
$ nix build --print-build-logs .#qbe.tests.can-run-hello-world
qbe-test-can-run-hello-world> One and one make 2!
```

###### Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143132
base-commit: a90064443bc2aaed44d02aa170484d317cb130de
