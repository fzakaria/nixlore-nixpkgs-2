From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Tue, 22 Dec 2020 08:56:06 +0000
Message-ID: <107268.c749428318@nixpkgs.nixlore.dev>
In-Reply-To: <107268@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#issuecomment-749428318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107268` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.rdkit
- python38Packages.rdkit
- python39Packages.rdkit

  2 packages built:

- coordgenlibs
- maeparser

Fails to build on darwin because inchi failds to build:
```
these derivations will be built:
  /nix/store/93dwx0vanag5scwr3yf5818lzv8zzb0j-inchi-1.05.drv
building '/nix/store/93dwx0vanag5scwr3yf5818lzv8zzb0j-inchi-1.05.drv'...
unpacking sources
unpacking source archive /nix/store/7j8zpnzw37y1g3pwyv9ds718ljgjqjc9-INCHI-1-SRC.zip
source root is INCHI-1-SRC
setting SOURCE_DATE_EPOCH to timestamp 1486122502 of file INCHI-1-SRC/INCHI_BASE/src/runichi2.c
patching sources
configuring
no configure script, doing nothing
building
build flags: -j4 -l4 SHELL=/nix/store/drz9yxh2v1swn9yl88c8w5g0x69b8wk2-bash-4.4-p23/bin/bash
gcc -fPIC -DTARGET_API_LIB -DCOMPILE_ANSI_ONLY -ansi -O3 -c ../../../INCHI_BASE/src/ichican2.c
gcc -fPIC -DTARGET_API_LIB -DCOMPILE_ANSI_ONLY -ansi -O3 -c ../../../INCHI_BASE/src/ichicano.c
gcc -fPIC -DTARGET_API_LIB -DCOMPILE_ANSI_ONLY -ansi -O3 -c ../../../INCHI_BASE/src/ichi_io.c
gcc -fPIC -DTARGET_API_LIB -DCOMPILE_ANSI_ONLY -ansi -O3 -c ../../../INCHI_BASE/src/ichierr.c
/nix/store/drz9yxh2v1swn9yl88c8w5g0x69b8wk2-bash-4.4-p23/bin/bash: gcc: command not found
/nix/store/drz9yxh2v1swn9yl88c8w5g0x69b8wk2-bash-4.4-p23/bin/bash: gcc: command not found
make: *** [makefile:196: ichicano.o] Error 127
make: *** Waiting for unfinished jobs....
make: *** [makefile:196: ichican2.o] Error 127
/nix/store/drz9yxh2v1swn9yl88c8w5g0x69b8wk2-bash-4.4-p23/bin/bash: gcc: command not found
make: *** [makefile:196: ichi_io.o] Error 127
/nix/store/drz9yxh2v1swn9yl88c8w5g0x69b8wk2-bash-4.4-p23/bin/bash: gcc: command not found
make: *** [makefile:196: ichierr.o] Error 127
builder for '/nix/store/93dwx0vanag5scwr3yf5818lzv8zzb0j-inchi-1.05.drv' failed with exit code 2
error: build of '/nix/store/93dwx0vanag5scwr3yf5818lzv8zzb0j-inchi-1.05.drv' failed
```
