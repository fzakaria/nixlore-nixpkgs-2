From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Improve musl support
Date: Sun, 29 Nov 2020 20:48:32 +0000
Message-ID: <105383.c735451689@nixpkgs.nixlore.dev>
In-Reply-To: <105383@nixpkgs.nixlore.dev>
References: <105383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105383#issuecomment-735451689
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building `pkgsStatic.rustc` to test the host platform part, but it looks like LLVM would need some fixes first:
```
  /nix/store/w5ywkv7ph4zji8lg46640p39042ajxw2-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/jgrasq40yhnvarrscqxyav98773mf5ib-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/lib/gcc/x86_64-unknown-linux-musl/9.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
  /nix/store/w5ywkv7ph4zji8lg46640p39042ajxw2-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/jgrasq40yhnvarrscqxyav98773mf5ib-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0/lib/gcc/x86_64-unknown-linux-musl/9.3.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
  /nix/store/w5ywkv7ph4zji8lg46640p39042ajxw2-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: final link failed: nonrepresentable section on output
  collect2: error: ld returned 1 exit status
  make[2]: *** [tools/polly/lib/CMakeFiles/LLVMPolly.dir/build.make:196: lib/LLVMPolly.so] Error 1
  make[1]: *** [CMakeFiles/Makefile2:31037: tools/polly/lib/CMakeFiles/LLVMPolly.dir/all] Error 2
  make: *** [Makefile:171: all] Error 2
builder for '/nix/store/1dkhrzniv1lvpza62jm6d0q0xbkinzjh-llvm-10.0.1-x86_64-unknown-linux-musl.drv' failed with exit code 1
cannot build derivation '/nix/store/rjswaxfhn3f37cifl2kxd89rr4asrsbv-rustc-1.47.0-x86_64-unknown-linux-musl.drv': 1 dependencies couldn't be built
```
