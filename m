From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cherrypy: 18.3.0 -> 18.6.0
Date: Sun, 09 Aug 2020 16:44:17 +0000
Message-ID: <94981.r463887874@nixpkgs.nixlore.dev>
In-Reply-To: <94981@nixpkgs.nixlore.dev>
References: <94981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94981#pullrequestreview-463887874
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. `bareos` is failing due to other issues.

bareos logs

```
Compiling unix_fifo_device.c
if [ -d "unix_fifo_device.d" ]; then ../../../autoconf/mkinstalldirs config.d; /nix/store/cc64vcf0g3l5ck0c5pfwflcacb8x7i4d-coreutils-8.31/bin/cp -r unix_fifo_device.d/. config.d/.; fi
mkdir -p -- config.d
Making libbareossd-fifo.la ...
/build/bareos-17.2.7-src/libtool --silent --tag=CXX --mode=link /nix/store/qpr8zp6anrcd94cq6cgn3vv27nv54dyd-gcc-wrapper-9.3.0/bin/g++    -L../../lib -o libbareossd-fifo.la unix_fifo_device.lo -export-dynamic -rpath /nix/store/i168lwdbjcdy29x94gdv3f7ic20jnw7y-bareos-17.2.7/lib -release 17.2.7 \
                                                   -soname libbareossd-fifo-17.2.7.so -lbareos
libtool: ESC[31mwarningESC(BESC[m: ESC[1m'/nix/store/s0i7mmnzapfyr24fxlv1n59f3f0lnqbx-gcc-9.3.0-lib/lib/libstdc++.la' seems to be movedESC(BESC[m
Compiling generic_tape_device.c
if [ -d "generic_tape_device.d" ]; then ../../../autoconf/mkinstalldirs config.d; /nix/store/cc64vcf0g3l5ck0c5pfwflcacb8x7i4d-coreutils-8.31/bin/cp -r generic_tape_device.d/. config.d/.; fi
Making libbareossd-gentape.la ...
/build/bareos-17.2.7-src/libtool --silent --tag=CXX --mode=link /nix/store/qpr8zp6anrcd94cq6cgn3vv27nv54dyd-gcc-wrapper-9.3.0/bin/g++    -L../../lib -o libbareossd-gentape.la generic_tape_device.lo -export-dynamic -rpath /nix/store/i168lwdbjcdy29x94gdv3f7ic20jnw7y-bareos-17.2.7/lib -release 17.2.7 \
                                                   -soname libbareossd-gentape-17.2.7.so -lbareos
libtool: ESC[31mwarningESC(BESC[m: ESC[1m'/nix/store/s0i7mmnzapfyr24fxlv1n59f3f0lnqbx-gcc-9.3.0-lib/lib/libstdc++.la' seems to be movedESC(BESC[m
Compiling gfapi_device.c
ESC[01mESC[Kgfapi_device.c:ESC[mESC[K In member function 'ESC[01mESC[Kvirtual bool gfapi_device::d_truncate(DCR*)ESC[mESC[K':
ESC[01mESC[Kgfapi_device.c:550:34:ESC[mESC[K ESC[01;31mESC[Kerror: ESC[mESC[Ktoo few arguments to function 'ESC[01mESC[Kint glfs_ftruncate(glfs_fd_t*, off_t, glfs_stat*, glfs_stat*)ESC[m
ESC[K'
  550 |       if (glfs_ftruncate(m_gfd, 0ESC[01;31mESC[K)ESC[mESC[K != 0) {
      |                                  ESC[01;31mESC[K^ESC[mESC[K
In file included from ESC[01mESC[K../backends/gfapi_device.h:31ESC[mESC[K,
                 from ESC[01mESC[Kgfapi_device.c:34ESC[mESC[K:
ESC[01mESC[K/nix/store/cmpp5gyplv2c8shgqrjslj62193nd76z-glusterfs-7.6/include/glusterfs/api/glfs.h:768:1:ESC[mESC[K ESC[01;36mESC[Knote: ESC[mESC[Kdeclared here
  768 | ESC[01;36mESC[Kglfs_ftruncateESC[mESC[K(glfs_fd_t *fd, off_t length, struct glfs_stat *prestat,
      | ESC[01;36mESC[K^~~~~~~~~~~~~~ESC[mESC[K
make[1]: *** [Makefile:217: gfapi_device.lo] Error 1
make[1]: Leaving directory '/build/bareos-17.2.7-src/src/stored/backends'
make: *** [GNUmakefile:167: src/stored/backends] Error 2
```

Reviewed-by: costrouc <costrouc@users.noreply.github.com>
