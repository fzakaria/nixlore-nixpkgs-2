From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: agda, nixos/tests/agda: LLVM error on aarch64-linux
Date: Wed, 03 Feb 2021 11:38:12 +0000
Message-ID: <111738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111738
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The test `nixos/tests/agda.nix` fails on `aarch64-linux` because it doesn't find LLVM:
```
Calling: /nix/store/jg9bfvlpmgwrmnzw2ny78lcz6gigqqqh-ghc-8.10.3-with-packages/bin/ghc -O -o /tmp/HelloWorld -Werror -i/tmp -main-is MAlonzo.Code.HelloWorld /tmp/MAlonzo/Code/HelloWorld.hs --make -fwarn-incomplete-patterns -fno-warn-overlapping-patterns
[  1 of 130] Compiling MAlonzo.RTE      ( MAlonzo/RTE.hs, MAlonzo/RTE.o )
Compilation error:

<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 9

<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 9
ghc: could not execute: opt
```
Note that Agda itself works fine, but the subsequent call to ghc doesn't succeed.

The correct resolution is probably to make sure that on `aarch64-linux`, the GHC called by Agda has an additional dependency on LLVM. (We could also make LLVM available on the test machine, but I think it's likely that Agda is actually broken on `aarch64-linux` in general, not just in the test.)

**Notify maintainers**

@alexarice @neosimsim

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111738
