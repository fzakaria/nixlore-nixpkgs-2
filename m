From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: 2022.20 -> 2022.43
Date: Thu, 10 Nov 2022 12:09:26 +0000
Message-ID: <197942.c1310189896@nixpkgs.nixlore.dev>
In-Reply-To: <197942@nixpkgs.nixlore.dev>
References: <197942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197942#issuecomment-1310189896
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also tried to compile this derivation locally but can't get it working, am I doing something wrong? I'm basically doing this

```nix
let 
  pkgs = import (builtins.fetchTarball "https://github.com/nixos/nixpkgs/archive/d01cb18be494e3d860fcfe6be4ad63614360333c.tar.gz") {};
in
pkgs.stdenv.mkDerivation {
    name = "littlemllibrary";
    buildInputs = [
        (pkgs.callPackage ./nix/vlang.nix {})
    ];
}
```

and vlang.nix is the file of this PR. Below is the log for the derivation when it's built.

```bash
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/26d9lsj6vlg0gq43wsj4blxl3kx4qa2k-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/y0g1mvsr6vygr61f9znljik9kl0x0inc-bash-5.1-p16/bin/bash local=1 VC=/nix/store/1gvh3kcvg5lhzx47vgi8m40zpcyyr8yj-source
ldd: /bin/ls: $No such file or directory
Using local vc
Using local tcc
The executable './thirdparty/tcc/tcc.exe' does not work.
gcc  -std=gnu99 -w -o v1.exe /nix/store/1gvh3kcvg5lhzx47vgi8m40zpcyyr8yj-source/v.c -lm -lpthread
./v1.exe -no-parallel -o v2.exe  cmd/v
./v2.exe -o ./v  cmd/v
rm -rf v1.exe v2.exe
==================
/nix/store/pmgnlnbygb95s4zc8sqhknz9sdz934pk-binutils-2.39/bin/ld: cannot find /build/source/thirdparty/tcc/lib/libgc.a: No such file or directory
collect2: error: ld returned 1 exit status
...
==================
(Use `v -cg` to print the entire error message)

builder error:
==================
C error. This should never happen.

This is a compiler bug, please report it using `v bug file.v`.

https://github.com/vlang/v/issues/new/choose

You can also use #help on Discord: https://discord.gg/vlang

make: *** [GNUmakefile:112: all] Error 1
```
