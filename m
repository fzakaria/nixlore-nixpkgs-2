From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mxnet: allow to compile without sse/f16c
Date: Sun, 06 Mar 2022 08:39:53 +0000
Message-ID: <162981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162981
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fix "illegal instruction" errors

some hardware is missing the `f16c` CPU feature
```
$ cat /proc/cpuinfo | grep ^flags | head -n1 | tr ' ' '\n' | grep -x -e sse -e f16c
sse
```
usage:
```nix
{
  buildInputs = [
    (mxnet.override { f16cSupport = false; })
  ];
```
background:

`illegal instruction` is thrown by [mxnet](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/mxnet/default.nix) ([cmake config](https://github.com/apache/incubator-mxnet/blob/438b2afbbd0ee3a359d5f18f057c7553ceff8382/config/linux.cmake#L91))
```
$ nix-shell -p gdb python3Packages.mxnet python3
$ gdb --args python3 -c 'import mxnet'
(gdb) run
Program received signal SIGILL, Illegal instruction.
(gdb) bt full
#0  0x00007fffd182d6c8 in dmlc::Registry<nnvm::Op>::Get() ()
   from /nix/store/amd0warvadsc8g02h7ra8fmmry24cffs-python3.9-mxnet-1.6.0/lib/python3.9/site-packages/mxnet/libmxnet.so
```
fix: build mxnet with `-DUSE_F16C=OFF`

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162981
base-commit: c5a78fde9c534d326a87e979621bc8647e5596a5
