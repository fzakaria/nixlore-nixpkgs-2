From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: fix linking against GCC libs for non-GCC
Date: Wed, 11 Aug 2021 14:33:14 +0000
Message-ID: <133512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133512
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`clang++` currently links programs statically against libstdc++, which is not expected as upstream clang as well as `g++` do not do so. It turns out that while `gccForLibs.lib` contains a `libstdc++.so.6`, the specified path does not exist (anymore?), so this change restores the likely intended behavior.
Without this change, clang finds a `libstdc++.a` by appending `../../..` to the `-L` flag above the changed line. Not sure where that is coming from, but with this change the flag order makes it find the .so first.

/cc @Ericson2314?
```bash
$ echo '#include <exception>\nint main() { throw std::exception(); }' > foo.cpp
$ nix shell nixpkgs#clang -c c++ foo.cpp
$ ldd a.out | grep libstd
$
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133512
base-commit: 47da9ffbd3864f1559f11bbc4e0830b57926d97b
