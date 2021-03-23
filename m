From: "bgrieder" <bgrieder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: undefined symbol: __clock_nanosleep, version GLIBC_PRIVATE in glibc-2.30
Date: Tue, 23 Mar 2021 17:59:04 +0000
Message-ID: <117388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117388
X-GitHub-Login: bgrieder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using rust nightly-2021-02-25 and `bindgen` 0.54 which uses `libclang` when generating artifacts during compilation.

Compilation fails with 
```
thread 'main' panicked at 'Unable to find libclang: "the `libclang` shared library at /nix/store/6d4slfirzp70mgxl9vll3kyg7dyaqci1-clang-7.1.0-lib/lib/libclang.so.7.1 could not be opened:
 /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/librt.so.1: undefined symbol: __clock_nanosleep, version GLIBC_PRIVATE"',  ~/.cargo/registry/src/github.com-1ecc6299db9ec823/bindgen-0.54.0/src/lib.rs:1959:31
```

However this symbol exists
```bash
❯ objdump -TC /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/librt.so.1 | grep  __clock_nanosleep                         
0000000000000000      DF *UND*  0000000000000000  GLIBC_PRIVATE __clock_nanosleep
```

and `libclang.so.7.1`  uses glibc 2.30

```bash
ldd /nix/store/6d4slfirzp70mgxl9vll3kyg7dyaqci1-clang-7.1.0-lib/lib/libclang.so.7.1
        linux-vdso.so.1 (0x00007ffe5af9f000)
        libdl.so.2 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libdl.so.2 (0x00007f869f36e000)
        libLLVM-7.1.so => /nix/store/hszh2d01d0j8jwinmnq4lz51rp25m6jd-llvm-7.1.0-lib/lib/libLLVM-7.1.so (0x00007f869af6c000)
        libpthread.so.0 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libpthread.so.0 (0x00007f869af4b000)
        libstdc++.so.6 => /nix/store/danv012gh0aakh8xnk2b35vahklz72mk-gcc-9.2.0-lib/lib/libstdc++.so.6 (0x00007f869ad6b000)
        libm.so.6 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libm.so.6 (0x00007f869ac2b000)
        libgcc_s.so.1 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libgcc_s.so.1 (0x00007f869ac0f000)
        libc.so.6 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libc.so.6 (0x00007f869aa50000)
        /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f86a127c000)
        libffi.so.7 => /nix/store/j2fdy70n25zaws892dc95yhj0gfhdxg6-libffi-3.3/lib/libffi.so.7 (0x00007f869aa43000)
        libz.so.1 => /nix/store/msp4hm62a75pdidlc3s2ymma2g5hsjjk-zlib-1.2.11/lib/libz.so.1 (0x00007f869aa26000)
        librt.so.1 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/librt.so.1 (0x00007f869aa1a000)
        libncursesw.so.6 => /nix/store/xhhkr936b9q5sz88jp4l29wljbbcg39k-ncurses-6.1-20190112/lib/libncursesw.so.6 (0x00007f869a9a9000)
        libxml2.so.2 => /nix/store/s6i7i83zn655c7ba08c83yb2b6k73s5z-libxml2-2.9.10/lib/libxml2.so.2 (0x00007f869a841000)
```        

The only thing I can think of is that glibc-2.32 which is also available is substituted somehow and that version does not have  `__clock_nanosleep`:

```bash
objdump -TC /nix/store/90illc73xfs933d06daq6d41njs8yh66-glibc-2.32-37/lib/librt.so.1 | grep __clock_nanosleep
```

The config is a bit complex but basically uses release-20.03 for nixpkgs. This config has previously worked on this computer and is working on other computers. I have tried to gc the store, completely re-install nix-shell, completely re-install the rust toolchain but to no avail.

What could be triggering this unexpected behavior ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117388
