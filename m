From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.loongarch64-linux.freshBootstrapTools.bootstrapFiles: fix build
Date: Tue, 02 May 2023 17:51:03 +0000
Message-ID: <229289.c1531897043@nixpkgs.nixlore.dev>
In-Reply-To: <229289@nixpkgs.nixlore.dev>
References: <229289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229289#issuecomment-1531897043
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, only these platforms will produce a `libnsl.so.1` :

```bash
$ find sysdeps/unix/sysv/linux | grep libnsl.abilist
sysdeps/unix/sysv/linux/arm/le/libnsl.abilist
sysdeps/unix/sysv/linux/arm/be/libnsl.abilist
sysdeps/unix/sysv/linux/powerpc/powerpc32/libnsl.abilist
sysdeps/unix/sysv/linux/powerpc/powerpc64/le/libnsl.abilist
sysdeps/unix/sysv/linux/powerpc/powerpc64/be/libnsl.abilist
sysdeps/unix/sysv/linux/nios2/libnsl.abilist
sysdeps/unix/sysv/linux/riscv/rv64/libnsl.abilist
sysdeps/unix/sysv/linux/alpha/libnsl.abilist
sysdeps/unix/sysv/linux/mips/mips32/libnsl.abilist
sysdeps/unix/sysv/linux/mips/mips64/libnsl.abilist
sysdeps/unix/sysv/linux/sh/le/libnsl.abilist
sysdeps/unix/sysv/linux/sh/be/libnsl.abilist
sysdeps/unix/sysv/linux/sparc/sparc64/libnsl.abilist
sysdeps/unix/sysv/linux/sparc/sparc32/libnsl.abilist
sysdeps/unix/sysv/linux/i386/libnsl.abilist
sysdeps/unix/sysv/linux/hppa/libnsl.abilist
sysdeps/unix/sysv/linux/s390/s390-32/libnsl.abilist
sysdeps/unix/sysv/linux/s390/s390-64/libnsl.abilist
sysdeps/unix/sysv/linux/x86_64/64/libnsl.abilist
sysdeps/unix/sysv/linux/x86_64/x32/libnsl.abilist
sysdeps/unix/sysv/linux/microblaze/le/libnsl.abilist
sysdeps/unix/sysv/linux/microblaze/be/libnsl.abilist
sysdeps/unix/sysv/linux/aarch64/libnsl.abilist
sysdeps/unix/sysv/linux/ia64/libnsl.abilist
sysdeps/unix/sysv/linux/m68k/coldfire/libnsl.abilist
sysdeps/unix/sysv/linux/m68k/m680x0/libnsl.abilist
```

And `loongarch/lp64` isn't in the list.
