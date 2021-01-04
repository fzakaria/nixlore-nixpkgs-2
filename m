From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.withPackages doesn't work when embedding python in C
Date: Mon, 04 Jan 2021 23:28:08 +0000
Message-ID: <108434.c754283477@nixpkgs.nixlore.dev>
In-Reply-To: <108434@nixpkgs.nixlore.dev>
References: <108434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108434#issuecomment-754283477
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the output of `nix-build` on my machine:
```
$ nix-build
these derivations will be built:
  /nix/store/hkjvrjcjp69nd123r5zgpllwrbllz0b9-example.drv
building '/nix/store/hkjvrjcjp69nd123r5zgpllwrbllz0b9-example.drv'...
unpacking sources
unpacking source archive /nix/store/a4ai863jd39yh0x4qljwgf7c98zmihcl-nix-embedding-failure-example
source root is nix-embedding-failure-example
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/xh9cijyqbznza3v5wb5rl6r7r11xd4f9-bash-4.4-p23/bin/bash
clang -lpython3.8 -I/nix/store/a7d6nz13j5rjn74kimvdfqziggxd3lp8-python3-3.8.5-env/include/python3.8 main.c
running tests
check flags: SHELL=/nix/store/xh9cijyqbznza3v5wb5rl6r7r11xd4f9-bash-4.4-p23/bin/bash VERBOSE=y check
./a.out
Today is Mon Jan  4 23:27:02 2021
Importing cffi
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'cffi'
make: *** [Makefile:5: check] Error 255
builder for '/nix/store/hkjvrjcjp69nd123r5zgpllwrbllz0b9-example.drv' failed with exit code 2
error: build of '/nix/store/hkjvrjcjp69nd123r5zgpllwrbllz0b9-example.drv' failed
```
