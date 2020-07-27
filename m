From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangMultiStdenv is unable to link i686 code
Date: Mon, 27 Jul 2020 19:05:10 +0000
Message-ID: <94023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94023
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently on a local checkout of c83e13315caadef275a5d074243c67503c558b3b, `clangMultiStdenv` is incapable of linking i686 code. If attempting to do so, `ld` finds only the x86_64 variants of some of the crucial compiler dependencies. I think this [Hydra test](https://hydra.nixos.org/build/123499852) is a relevant failure, started failing 2020-07-03.

**To Reproduce**
Steps to reproduce the behavior:
1. Try to build a 32-bit binary in a derivation via `clangMultiStdenv` (specifically this stdenv, not just `clang_multi`)

Linker will be unable to find any of the gcc dependencies (`-lgcc`, `libgcc_s.so.1`, `crtbeginS.o`, `crtendS.o`, …)

**Expected behavior**
The code compiles fine without any problems. (https://github.com/darlinghq/darling/tree/master/src/libelfloader/native)

**Screenshots**
(Code is a derivation I've been working on, shouldn't matter for this bug.)
![grafik](https://user-images.githubusercontent.com/23431373/88576910-7b1ce200-d046-11ea-8ab3-6f1bbbb35b35.png)


**Additional context**
Fetching a shell with `clang_multi` and running the same command works fine.

**Notify maintainers**
Don't know who or what broke it, only that it did break at some point.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.176, NixOS, 19.09.2518.8260cd5bc65 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2518.8260cd5bc65"`
 - channels(bt1cn): `"unstable-20.09pre235279.5717d9d2f7c, stable-19.09.1686.69ed29f5f41"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

(I know I should update my system)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- clangMultiStdenv
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94023
