From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Wed, 03 Feb 2021 11:23:24 +0000
Message-ID: <110512.c772436316@nixpkgs.nixlore.dev>
In-Reply-To: <110512@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#issuecomment-772436316
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the ofborg log (https://github.com/NixOS/nixpkgs/pull/110512/checks?check_run_id=1763878523, https://logs.nix.ci/?key=nixos/nixpkgs.110512&attempt_id=aff76ab4-d296-4a6a-a582-812206b972b0) I'm finding this error:
```
Calling: /nix/store/s6m8wrj6jkw15b6v5zzjq5z2ffhav4sc-ghc-8.10.3-with-packages/bin/ghc -O -o /tmp/HelloWorld -Werror -i/tmp -main-is MAlonzo.Code.HelloWorld /tmp/MAlonzo/Code/HelloWorld.hs --make -fwarn-incomplete-patterns -fno-warn-overlapping-patterns
[  1 of 130] Compiling MAlonzo.RTE      ( MAlonzo/RTE.hs, MAlonzo/RTE.o )
Compilation error:
<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 9
<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 9
ghc: could not execute: opt
error: 
Traceback (most recent call last):
  File "/nix/store/rygmgy4c0p0q8qkgk6ackryylps2g3bm-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 20, in <module>
  File "/nix/store/rygmgy4c0p0q8qkgk6ackryylps2g3bm-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
    raise Exception(
Exception: command `agda -l standard-library -i . -c HelloWorld.agda` failed (exit code 1)
cleaning up
killing machine (pid 10)
(0.00 seconds)
```
It seems that on `aarch64-linux`, `llvm` isn't properly installed. I don't believe that's related to this PR.
