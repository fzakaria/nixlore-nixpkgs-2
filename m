From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangMultiStdenv is unable to link i686 code
Date: Sat, 02 Apr 2022 14:31:50 +0000
Message-ID: <94023.c1086652808@nixpkgs.nixlore.dev>
In-Reply-To: <94023@nixpkgs.nixlore.dev>
References: <94023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94023#issuecomment-1086652808
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any updates on the issue or what we could do to help speed up the development of a fix?

For reference, I have tried to use `clang_multi` from the current master branch:

```
$ clang -m32 /tmp/testcase001.c 
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc.a when searching for -lgcc
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc.a when searching for -lgcc
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libc.so when searching for -lc
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc.a when searching for -lgcc
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: skipping incompatible /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc.a when searching for -lgcc
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: i386:x86-64 architecture of input file `/nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crt1.o' is incompatible with i386 output
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: i386:x86-64 architecture of input file `/nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crti.o' is incompatible with i386 output
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: i386:x86-64 architecture of input file `/nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtbegin.o' is incompatible with i386 output
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: i386:x86-64 architecture of input file `/nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtend.o' is incompatible with i386 output
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: i386:x86-64 architecture of input file `/nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtn.o' is incompatible with i386 output
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: /nix/store/vg6pnga4110qjbm8s3sz4i2pwnv968qr-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crt1.o: file class ELFCLASS64 incompatible with ELFCLASS32
/nix/store/wa59khxfvx6nf1wgdr5bjyyf9rdk23jc-binutils-2.35.2/bin/ld: final link failed: file in wrong format
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```

EDIT: Referencing in @Ericson2314
