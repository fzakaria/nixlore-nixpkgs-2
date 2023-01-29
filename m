From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] radare2.plugins.r2ghidra: init at 5.8.2
Date: Sun, 29 Jan 2023 15:38:21 +0000
Message-ID: <213388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213388
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

add ghidra plugin for radare2

fix #86448

###### TODO

- [ ] radare2.withPlugins probably should accept a list of packages, not a list of strings
- [x] make it work with `iaito`
- [ ] make it work with `rizin`
- [ ] make it work with `cutter`
- [ ] add more radare2 plugins from https://github.com/radareorg/radare2-pm

###### Testing
```sh
# build
nix-build -E 'with import ./. {}; (radare2.withPlugins ["r2ghidra"])'

# shell
nix-shell -E 'with import ./. {}; mkShell { buildInputs = [ (radare2.withPlugins ["r2ghidra"]) hello ]; }'
r2 $(which hello)
# aa
# s main
# pdg
```
result
```c
void entry0(ulong noname_0, ulong noname_1, ulong arg3)

{
    ulong unaff_retaddr;
    uchar auStack8 [8];
    
    (*_reloc.__libc_start_main)
              (main, unaff_retaddr, &stack0x00000008, sym.__libc_csu_init, sym.__libc_csu_fini, arg3, auStack8);
    do {
    // WARNING: Do nothing block with infinite loop
    } while( true );
}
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### maintainers

radare2 maintainers @raskin @makefu @mic92 @arkivm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213388
base-commit: 1e80cf4ae776328e1c8dcdbbc0e0b478ecf112c1
