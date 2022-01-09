From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbrola: fix cross compilation
Date: Sun, 09 Jan 2022 12:14:53 +0000
Message-ID: <154087.c1008286359@nixpkgs.nixlore.dev>
In-Reply-To: <154087@nixpkgs.nixlore.dev>
References: <154087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154087#issuecomment-1008286359
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it fails without this change:

```
...
gcc -ansi -pedantic -DLITTLE_ENDIAN -O6 -IParser -IStandalone -IMisc -ILibOneChannel -ILibMultiChannel -IEngine -IDatabase -Wall -DROMDATABASE_STORE -DROMDATABASE_INIT -DSIGNAL  -o Bin/Standalone/Standalone/synth.o -c Standalone/synth.c
/nix/store/v1d8l3zqnia3hccqd0701szhlx22g54z-bash-5.1-p8/bin/bash: line 1: gcc: command not found
make: *** [Makefile:150: Bin/Standalone/Standalone/synth.o] Error 127
builder for '/nix/store/5vlkm9r3hdyzgfkivymb3vxq5dbxa0i2-mbrola-riscv64-unknown-linux-gnu-3.3.drv' failed with exit code 2
error: build of '/nix/store/5vlkm9r3hdyzgfkivymb3vxq5dbxa0i2-mbrola-riscv64-unknown-linux-gnu-3.3.drv' failed
```

and works with this change:

```
[davidak@gaming:~/code/nixpkgs]$ nix-build . -A pkgsCross.riscv64.mbrola
...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bv00bp3k71q8p8gp712n83d914kq31iq-mbrola-riscv64-unknown-linux-gnu-3.3
shrinking /nix/store/bv00bp3k71q8p8gp712n83d914kq31iq-mbrola-riscv64-unknown-linux-gnu-3.3/bin/mbrola
riscv64-unknown-linux-gnu-strip is /nix/store/n4pyn69crs68zmidxhacmmsqajs982jn-riscv64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-10.3.0/bin/riscv64-unknown-linux-gnu-strip
stripping (with command riscv64-unknown-linux-gnu-strip and flags -S) in /nix/store/bv00bp3k71q8p8gp712n83d914kq31iq-mbrola-riscv64-unknown-linux-gnu-3.3/bin
patching script interpreter paths in /nix/store/bv00bp3k71q8p8gp712n83d914kq31iq-mbrola-riscv64-unknown-linux-gnu-3.3
checking for references to /build/ in /nix/store/bv00bp3k71q8p8gp712n83d914kq31iq-mbrola-riscv64-unknown-linux-gnu-3.3...
/nix/store/bv00bp3k71q8p8gp712n83d914kq31iq-mbrola-riscv64-unknown-linux-gnu-3.3
```
