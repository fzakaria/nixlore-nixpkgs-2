From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kvmfr fails to build when compiling kernel with clang
Date: Fri, 10 Jun 2022 04:03:32 +0000
Message-ID: <171995.c1151911652@nixpkgs.nixlore.dev>
In-Reply-To: <171995@nixpkgs.nixlore.dev>
References: <171995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171995#issuecomment-1151911652
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing a very similar issue with system76-io

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/w8lcpbbi0zd3kb5hh85pn6s80978wqjq-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash KERNEL_DIR=/nix/store/rmg8pgf2lvrix3akg0x3dlq23cqj9pnr-linux-5.17.7>
make -C "/nix/store/rmg8pgf2lvrix3akg0x3dlq23cqj9pnr-linux-5.17.7-dev/lib/modules/5.17.7/build" M="/build/source" modules
make[1]: Entering directory '/nix/store/rmg8pgf2lvrix3akg0x3dlq23cqj9pnr-linux-5.17.7-dev/lib/modules/5.17.7/build'
warning: the compiler differs from the one used to build the kernel
  The kernel was built by: clang version 13.0.1
  You are using:
  CC [M]  /build/source/system76-io.o
/nix/store/14lypyys4gfcl982rjddxa6jg7msqz9q-bash-5.1-p16/bin/bash: line 1: gcc: command not found
make[2]: *** [/nix/store/rmg8pgf2lvrix3akg0x3dlq23cqj9pnr-linux-5.17.7-dev/lib/modules/5.17.7/source/scripts/Makefile.build:288: /build/source/system76->
make[1]: *** [/nix/store/rmg8pgf2lvrix3akg0x3dlq23cqj9pnr-linux-5.17.7-dev/lib/modules/5.17.7/source/Makefile:1831: /build/source] Error 2
make[1]: Leaving directory '/nix/store/rmg8pgf2lvrix3akg0x3dlq23cqj9pnr-linux-5.17.7-dev/lib/modules/5.17.7/build'
make: *** [Makefile:5: all] Error 2
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.05 (Quokka), 22.05.20220518.48037fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
