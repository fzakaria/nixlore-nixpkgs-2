From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: z3 has gcc as unnecessary runtime dependency
Date: Mon, 19 Apr 2021 15:30:08 +0000
Message-ID: <119876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119876
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The outputs `z3.out` and `z3.lib` depend on `gcc`, which I think is unnecessarily large:
```
$ nix path-info -rsSh /nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib
/nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40         29.6M   31.4M
/nix/store/2c1vj7z75nqc3lnr8y1236x3fkd1j8hy-libunistring-0.9.10    1.6M    1.6M
/nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib         5.7M   37.1M
/nix/store/vgyc73zgmql5gjjqz4df9nfsjvil2dss-libidn2-2.3.0        217.5K    1.8M
```
**To Reproduce**
Note that I put comments in the output between `[` and `]`.

First, reproduce for `z3.out`:
```
$ nix build .#legacyPackages.x86_64-linux.z3
$ ldd result/bin/z3
        linux-vdso.so.1 (0x00007ffded384000)
        libpthread.so.0 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libpthread.so.0 (0x00007f051c3d6000)
        libstdc++.so.6 => /nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib/lib/libstdc++.so.6 (0x00007f051c201000)
        libm.so.6 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libm.so.6 (0x00007f051c0be000)
        libgcc_s.so.1 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libgcc_s.so.1 (0x00007f051c0a4000)
        libc.so.6 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6 (0x00007f051bee3000)
        /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/ld-linux-x86-64.so.2 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib64/ld-linux-x86-64.so.2 (0x00007f051c3f9000)
$ nix-store -q --references result
/nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40
/nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib   [OFFENDING REF]
```
Then, reproduce for `z3.lib`:
```
$ nix build .#legacyPackages.x86_64-linux.z3.lib
$ ldd result-lib/lib/libz3.so
        linux-vdso.so.1 (0x00007fffc9e94000)
        libpthread.so.0 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libpthread.so.0 (0x00007f6d2771f000)
        libstdc++.so.6 => /nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib/lib/libstdc++.so.6 (0x00007f6d2754a000)
        libm.so.6 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libm.so.6 (0x00007f6d27407000)
        libgcc_s.so.1 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libgcc_s.so.1 (0x00007f6d273ed000)
        libc.so.6 => /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib/libc.so.6 (0x00007f6d2722c000)
        /nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib64/ld-linux-x86-64.so.2 (0x00007f6d28f87000)
$ nix-store -q --references result
/nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40
/nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib  [OFFENDING REF]
```
**Expected behavior**

`z3` and `libz3.so` should not depend on `gcc` (which is quite large), but on "something smaller" that provides `libstdc++.so.6`.

**Notify maintainers**

@thoughtpolice @ttuegel

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.26, NixOS, 21.05.20210415.dcdf30a (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-20.09.2674.a058d005b3c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: z3
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119876
