From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Sun, 16 Aug 2020 13:58:55 +0000
Message-ID: <95425.c674529997@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-674529997
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this happens, but not on the HLS level.
I have noticed that if I delete `rm -Rf ~/.stack` then rerun HLS, it says at one point:

```
> [1 of 2] Compiling Main             ( /home/arsleust/.stack/setup-exe-src/setup-mPHDZzAJ.hs, /home/arsleust/.stack/setup-exe-src/setup-mPHDZzAJ.o )
> [2 of 2] Compiling StackSetupShim   ( /home/arsleust/.stack/setup-exe-src/setup-shim-mPHDZzAJ.hs, /home/arsleust/.stack/setup-exe-src/setup-shim-mPHDZzAJ.o )
> Linking /home/arsleust/.stack/setup-exe-cache/x86_64-linux/tmp-Cabal-simple_mPHDZzAJ_3.0.1.0_ghc-8.8.3 ...
```

and I can inspect:

```
$ ldd /home/arsleust/.stack/setup-exe-cache/x86_64-linux/Cabal-simple_mPHDZzAJ_3.0.1.0_ghc-8.8.3
        linux-vdso.so.1 (0x00007ffc9aaf8000)
        libm.so.6 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libm.so.6 (0x00007f136274b000)
        librt.so.1 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/librt.so.1 (0x00007f1362741000)
        libutil.so.1 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libutil.so.1 (0x00007f136273c000)
        libdl.so.2 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libdl.so.2 (0x00007f1362735000)
        libpthread.so.0 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libpthread.so.0 (0x00007f1362714000)
        libgmp.so.10 => /nix/store/vw909fhky273h9waklv0fm7m7bn0j4qy-gmp-6.2.0/lib/libgmp.so.10 (0x00007f1362672000)
        libffi.so.7 => /nix/store/6ihjyc8ylagb4s7mbg02zbazldwwwjzk-libffi-3.3/lib/libffi.so.7 (0x00007f1362665000)
        libnuma.so.1 => /nix/store/h38pd7vcaqsaanv6z3qw1i1917kzppbb-numactl-2.0.13/lib/libnuma.so.1 (0x00007f1362656000)
        libc.so.6 => /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/libc.so.6 (0x00007f1362497000)
        /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/lib/ld-linux-x86-64.so.2 => /nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007f136288d000)
```

so I think that:
- all my executables use the 2.31 new version
- somehow this cabal executable compiled upon `stack` start is linked to the older version
