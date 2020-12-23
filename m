From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc_multi build input ignored
Date: Wed, 23 Dec 2020 23:31:07 +0000
Message-ID: <107504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107504
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Passing `gcc_multi` as `buildInputs` to a shell seems to be ignored.

**To Reproduce**

Inside this shell:
```nix
mkShell {
  buildInputs = [ pkgs.gcc_multi ];
}
```
This command unexpectedly fails:
```
$ nix-shell --run 'gcc test.c'
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0
/libgcc.a when searching for -lgcc
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: cannot find -lgcc
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/libgcc_s.so.1 when searching for 
libgcc_s.so.1
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/fym51l26jrpzhlvaj607wd3im9511j2q-gcc-9.3.0-lib/lib/libgcc_s.so.1 when searching f
or libgcc_s.so.1
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/fym51l26jrpzhlvaj607wd3im9511j2q-gcc-9.3.0-lib/lib/libgcc_s.so.1 when searching f
or libgcc_s.so.1
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/libgcc_s.so.1 when searching for 
libgcc_s.so.1
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: cannot find libgcc_s.so.1
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0
/libgcc.a when searching for -lgcc
/nix/store/hiwz81i1g3fn3p0acjs042a4h5fri6dh-binutils-2.31.1/bin/ld: cannot find -lgcc
collect2: error: ld returned 1 exit status
```
I tried swapping `stdenv` with `stdenvNoCC` in the definition of `mkShell` (https://github.com/NixOS/nixpkgs/commit/49581dbf37843a8007e89fc21b5422591292c7b6):
```
$ nix-shell -I nixpkgs=$X --run 'gcc test.c'
/nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/d40flzbdd08ryq1cdsgjfam0gnb8kgic-glibc-multi-2.30/lib/libgcc_s.so.1 when searchin
g for libgcc_s.so.1
/nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/c8b39lw5v9vw2xnvmv7r46frrjwh3l3g-gcc-9.3.0-lib/lib64/libgcc_s.so.1 when searching
 for libgcc_s.so.1
/nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/d40flzbdd08ryq1cdsgjfam0gnb8kgic-glibc-multi-2.30/lib/libc.so when searching for 
-lc
/nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/d40flzbdd08ryq1cdsgjfam0gnb8kgic-glibc-multi-2.30/lib/libgcc_s.so.1 when searchin
g for libgcc_s.so.1
/nix/store/3b3ighb83nhifa1v4n7855hlbdl1mhf9-binutils-2.31.1/bin/ld: skipping incompatible /nix/store/c8b39lw5v9vw2xnvmv7r46frrjwh3l3g-gcc-9.3.0-lib/lib64/libgcc_s.so.1 when searching
 for libgcc_s.so.1
```
However, this is not enough to fix `nix-shell -p`:
```sh
$ nix-shell -p gcc --run 'which gcc'
/nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/gcc
$ nix-shell -p gcc_multi --run 'which gcc'
/nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/gcc
```
**Notify maintainers**

@zimbatm

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mkShell
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107504
