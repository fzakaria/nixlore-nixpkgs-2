From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangMultiStdenv is unable to link i686 code
Date: Fri, 04 Jun 2021 15:18:15 +0000
Message-ID: <94023.c854807457@nixpkgs.nixlore.dev>
In-Reply-To: <94023@nixpkgs.nixlore.dev>
References: <94023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94023#issuecomment-854807457
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken, see https://hydra.nixos.org/build/143310420.

```
checking whether compiler builds valid C binaries... ok
checking whether compiler builds valid 32bit C binaries... /nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc.a when searching for -lgcc
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc.a when searching for -lgcc
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libc.so when searching for -lc
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc.a when searching for -lgcc
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: skipping incompatible /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/libgcc.a when searching for -lgcc
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: i386:x86-64 architecture of input file `/nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crt1.o' is incompatible with i386 output
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: i386:x86-64 architecture of input file `/nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crti.o' is incompatible with i386 output
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: i386:x86-64 architecture of input file `/nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtbegin.o' is incompatible with i386 output
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: i386:x86-64 architecture of input file `/nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtend.o' is incompatible with i386 output
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: i386:x86-64 architecture of input file `/nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crtn.o' is incompatible with i386 output
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: /nix/store/dky9y2lh8q8wk8v55mbh5vjcbvj9klb8-gcc-multi-sysroot/lib/gcc/x86_64-unknown-linux-gnu/10.3.0/crt1.o: file class ELFCLASS64 incompatible with ELFCLASS32
/nix/store/77i6h1kjpdww9zzpvkmgyym2mz65yff1-binutils-2.35.1/bin/ld: final link failed: file in wrong format
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/fzqxsfi21kjqkw0j6s37dl597zln3cfv-cc-multilib-test.drv' failed with exit code 1
```
