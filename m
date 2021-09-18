From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix cross-compilation, enable strictDeps
Date: Sat, 18 Sep 2021 10:06:11 +0000
Message-ID: <138303.c922252792@nixpkgs.nixlore.dev>
In-Reply-To: <138303@nixpkgs.nixlore.dev>
References: <138303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138303#issuecomment-922252792
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiling for musl still fails:
```
[yuka@nixos:~/proj/nixfiles]$ nix build 'git+https://github.com/Mindavi/nixpkgs?ref=tpm2-tss/cross#pkgsStatic.tpm2-tss'
error: builder for '/nix/store/rmj6cy9sfrj0v57rnd1jzj5g9sl4ybfb-cmocka-static-x86_64-unknown-linux-musl-1.1.5.drv' failed with exit code 2;
       last 10 log lines:
       > [ 18%] Building C object example/mock/uptime/CMakeFiles/uptime.dir/uptime.c.o
       > [ 22%] Linking C executable uptime
       > [ 22%] Built target uptime
       > [ 27%] Linking C shared library libcmocka.so
       > /nix/store/2hnyzi21y3gp9l1m48sgxzz1s2n0d61p-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/syy43yipps3sx8m9lva3l7fxf9lqpdh2-x86_64-unknown-linux-musl-stage-final-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-musl/10.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
       > /nix/store/2hnyzi21y3gp9l1m48sgxzz1s2n0d61p-x86_64-unknown-linux-musl-binutils-2.35.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/syy43yipps3sx8m9lva3l7fxf9lqpdh2-x86_64-unknown-linux-musl-stage-final-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-musl/10.3.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [src/CMakeFiles/cmocka.dir/build.make:97: src/libcmocka.so.0.7.0] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:239: src/CMakeFiles/cmocka.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/rmj6cy9sfrj0v57rnd1jzj5g9sl4ybfb-cmocka-static-x86_64-unknown-linux-musl-1.1.5.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-ncurses-6.2-x86_64-unknown-linux-musl.drv-1': Directory not empty
error: 1 dependencies of derivation '/nix/store/mghirs4l99wdyvlwvgih8gissq1slsrx-tpm2-tss-static-x86_64-unknown-linux-musl-3.0.3.drv' failed to build

[yuka@nixos:~/proj/nixfiles]$
