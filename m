From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: allow to build position-independent static executable
Date: Sat, 22 May 2021 10:04:05 +0000
Message-ID: <123989.c846385624@nixpkgs.nixlore.dev>
In-Reply-To: <123989@nixpkgs.nixlore.dev>
References: <123989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123989#issuecomment-846385624
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what archlinux produces:
```
[root@213013bf7066 ~]# gcc -v -static-pie -o main main.c
Using built-in specs.
COLLECT_GCC=gcc
COLLECT_LTO_WRAPPER=/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/lto-wrapper
Target: x86_64-pc-linux-gnu
Configured with: /build/gcc/src/gcc/configure --prefix=/usr --libdir=/usr/lib --libexecdir=/usr/lib --mandir=/usr/share/man --infodir=/usr/share/info --with-bugurl=https://bugs.archlinux.org/ --enable-languages=c,c++,ada,fortran,go,lto,objc,obj-c++,d --with-isl --with-linker-hash-style=gnu --with-system-zlib --enable-__cxa_atexit --enable-cet=auto --enable-checking=release --enable-clocale=gnu --enable-default-pie --enable-default-ssp --enable-gnu-indirect-function --enable-gnu-unique-object --enable-install-libiberty --enable-linker-build-id --enable-lto --enable-multilib --enable-plugin --enable-shared --enable-threads=posix --disable-libssp --disable-libstdcxx-pch --disable-libunwind-exceptions --disable-werror gdc_include_dir=/usr/include/dlang/gdc
Thread model: posix
Supported LTO compression algorithms: zlib zstd
gcc version 11.1.0 (GCC)
COLLECT_GCC_OPTIONS='-v' '-static-pie' '-o' 'main' '-mtune=generic' '-march=x86-64'
 /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/cc1 -quiet -v main.c -quiet -dumpbase main.c -dumpbase-ext .c -mtune=generic -march=x86-64 -version -o /tmp/cc30fNCE.s
GNU C17 (GCC) version 11.1.0 (x86_64-pc-linux-gnu)
        compiled by GNU C version 11.1.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
ignoring nonexistent directory "/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/../../../../x86_64-pc-linux-gnu/include"
#include "..." search starts here:
#include <...> search starts here:
 /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/include
 /usr/local/include
 /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/include-fixed
 /usr/include
End of search list.
GNU C17 (GCC) version 11.1.0 (x86_64-pc-linux-gnu)
        compiled by GNU C version 11.1.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.24-GMP

GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
Compiler executable checksum: 3d0ac5c030c008e73f10e8b66957dbfa
COLLECT_GCC_OPTIONS='-v' '-static-pie' '-o' 'main' '-mtune=generic' '-march=x86-64'
 as -v --64 -o /tmp/ccnTcBWQ.o /tmp/cc30fNCE.s
GNU assembler version 2.36.1 (x86_64-pc-linux-gnu) using BFD version (GNU Binutils) 2.36.1
COMPILER_PATH=/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/:/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/:/usr/lib/gcc/x86_64-pc-linux-gnu/:/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/:/usr/lib/gcc/x86_64-pc-linux-gnu/
LIBRARY_PATH=/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/:/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/../../../../lib/:/lib/../lib/:/usr/lib/../lib/:/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/../../../:/lib/:/usr/lib/
COLLECT_GCC_OPTIONS='-v' '-static-pie' '-o' 'main' '-mtune=generic' '-march=x86-64' '-dumpdir' 'main.'
 /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/collect2 -plugin /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/liblto_plugin.so -plugin-opt=/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/lto-wrapper -plugin-opt=-fresolution=/tmp/ccZ96sde.res -plugin-opt=-pass-through=-lgcc -plugin-opt=-pass-through=-lgcc_eh -plugin-opt=-pass-through=-lc --build-id --eh-frame-hdr --hash-style=gnu -m elf_x86_64 -static -pie --no-dynamic-linker -z text -pie -o main /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/../../../../lib/rcrt1.o /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/../../../../lib/crti.o /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/crtbeginS.o -L/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0 -L/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/../../../../lib -L/lib/../lib -L/usr/lib/../lib -L/usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/../../.. /tmp/ccnTcBWQ.o --start-group -lgcc -lgcc_eh -lc --end-group /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/crtendS.o /usr/lib/gcc/x86_64-pc-linux-gnu/11.1.0/../../../../lib/crtn.o
COLLECT_GCC_OPTIONS='-v' '-static-pie' '-o' 'main' '-mtune=generic' '-march=x86-64' '-dumpdir' 'main.'
```
This is Nixpkgs:
```
╰─ % gcc -v -static-pie -o ./main main.c
Using built-in specs.
COLLECT_GCC=/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/bin/gcc
COLLECT_LTO_WRAPPER=/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/lto-wrapper
Target: x86_64-unknown-linux-gnu
Configured with:
Thread model: posix
Supported LTO compression algorithms: zlib
gcc version 10.2.0 (GCC)
COLLECT_GCC_OPTIONS='-O2' '-D' '_FORTIFY_SOURCE=2' '-fstack-protector-strong' '--param=ssp-buffer-size=4' '-fno-strict-overflow' '-Wformat=1' '-Wformat-security' '-Werror=format-security' '-fPIC' '-v' '-static-pie' '-o' './main' '-B' '/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib' '-B' '/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/' '-idirafter' '/nix/store/9kj4zgykka9ypm1wzvhngs7lcx951lm7-glibc-2.32-40-dev/include' '-idirafter' '/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed' '-B' '/nix/store/rgybqkxfkajlmblix7sfcr0jlsj41r8y-gcc-wrapper-10.2.0/bin/' '-frandom-seed=hq9nk61nxq' '-isystem' '/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include' '-isystem' '/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include' '-isystem' '/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include' '-isystem' '/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include' '-L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib' '-L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib' '-L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib' '-L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib' '-L/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib' '-L/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib' '-mtune=generic' '-march=x86-64' '-fcommon'
 /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/cc1 -quiet -v -D _FORTIFY_SOURCE=2 -idirafter /nix/store/9kj4zgykka9ypm1wzvhngs7lcx951lm7-glibc-2.32-40-dev/include -idirafter /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed -isystem /nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include -isystem /nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include -isystem /nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include -isystem /nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include main.c -quiet -dumpbase main.c -mtune=generic -march=x86-64 -auxbase main -O2 -Wformat=1 -Wformat-security -Werror=format-security -version -fstack-protector-strong -fno-strict-overflow -fPIC -frandom-seed=hq9nk61nxq -fcommon --param=ssp-buffer-size=4 -o /run/user/1000/cc6Ggpn2.s
GNU C17 (GCC) version 10.2.0 (x86_64-unknown-linux-gnu)
        compiled by GNU C version 10.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.20-GMP

GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
ignoring duplicate directory "/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include"
ignoring duplicate directory "/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include"
ignoring nonexistent directory "/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/../../../../x86_64-unknown-linux-gnu/include"
ignoring duplicate directory "/nix/store/9kj4zgykka9ypm1wzvhngs7lcx951lm7-glibc-2.32-40-dev/include"
ignoring duplicate directory "/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include
 /nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include
 /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include
 /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/include
 /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed
 /nix/store/9kj4zgykka9ypm1wzvhngs7lcx951lm7-glibc-2.32-40-dev/include
End of search list.
GNU C17 (GCC) version 10.2.0 (x86_64-unknown-linux-gnu)
        compiled by GNU C version 10.2.0, GMP version 6.2.1, MPFR version 4.1.0, MPC version 1.2.1, isl version isl-0.20-GMP

GGC heuristics: --param ggc-min-expand=100 --param ggc-min-heapsize=131072
Compiler executable checksum: 51e193d705b8aa8fb3d71b10edfdea16
COLLECT_GCC_OPTIONS='-O2' '-D' '_FORTIFY_SOURCE=2' '-fstack-protector-strong' '--param=ssp-buffer-size=4' '-fno-strict-overflow' '-Wformat=1' '-Wformat-security' '-Werror=format-security' '-fPIC' '-v' '-static-pie' '-o' './main' '-B' '/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib' '-B' '/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/' '-idirafter' '/nix/store/9kj4zgykka9ypm1wzvhngs7lcx951lm7-glibc-2.32-40-dev/include' '-idirafter' '/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed' '-B' '/nix/store/rgybqkxfkajlmblix7sfcr0jlsj41r8y-gcc-wrapper-10.2.0/bin/' '-frandom-seed=hq9nk61nxq' '-isystem' '/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include' '-isystem' '/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include' '-isystem' '/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include' '-isystem' '/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include' '-L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib' '-L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib' '-L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib' '-L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib' '-L/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib' '-L/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib' '-mtune=generic' '-march=x86-64' '-fcommon'
 /nix/store/rgybqkxfkajlmblix7sfcr0jlsj41r8y-gcc-wrapper-10.2.0/bin/as -v --64 -o /run/user/1000/ccRh84Q2.o /run/user/1000/cc6Ggpn2.s
GNU assembler version 2.35.1 (x86_64-unknown-linux-gnu) using BFD version (GNU Binutils) 2.35.1
COMPILER_PATH=/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib/:/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/:/nix/store/rgybqkxfkajlmblix7sfcr0jlsj41r8y-gcc-wrapper-10.2.0/bin/:/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/:/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/:/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/:/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/:/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/
LIBRARY_PATH=/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib/:/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/:/nix/store/rgybqkxfkajlmblix7sfcr0jlsj41r8y-gcc-wrapper-10.2.0/bin/:/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/:/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/../../../../lib64/:/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/../../../
COLLECT_GCC_OPTIONS='-O2' '-D' '_FORTIFY_SOURCE=2' '-fstack-protector-strong' '--param=ssp-buffer-size=4' '-fno-strict-overflow' '-Wformat=1' '-Wformat-security' '-Werror=format-security' '-fPIC' '-v' '-static-pie' '-o' './main' '-B' '/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib' '-B' '/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/' '-idirafter' '/nix/store/9kj4zgykka9ypm1wzvhngs7lcx951lm7-glibc-2.32-40-dev/include' '-idirafter' '/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed' '-B' '/nix/store/rgybqkxfkajlmblix7sfcr0jlsj41r8y-gcc-wrapper-10.2.0/bin/' '-frandom-seed=hq9nk61nxq' '-isystem' '/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include' '-isystem' '/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include' '-isystem' '/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include' '-isystem' '/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include' '-L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib' '-L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib' '-L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib' '-L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib' '-L/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib' '-L/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib' '-mtune=generic' '-march=x86-64' '-fcommon'
 /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/collect2 -plugin /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/liblto_plugin.so -plugin-opt=/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/libexec/gcc/x86_64-unknown-linux-gnu/10.2.0/lto-wrapper -plugin-opt=-fresolution=/run/user/1000/cc9Zbok4.res -plugin-opt=-pass-through=-lgcc -plugin-opt=-pass-through=-lgcc_eh -plugin-opt=-pass-through=-lc --eh-frame-hdr -m elf_x86_64 -static -pie --no-dynamic-linker -z text -o ./main /nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/rcrt1.o /nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/crti.o /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/crtbeginS.o -L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib -L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib -L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib -L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib -L/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib -L/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib -L/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib -L/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib -L/nix/store/rgybqkxfkajlmblix7sfcr0jlsj41r8y-gcc-wrapper-10.2.0/bin -L/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0 -L/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/../../../../lib64 -L/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/../../.. /run/user/1000/ccRh84Q2.o -rpath /nix/store/hq9nk61nxqym59dknykxqqnsmynwziln-env/lib64 -rpath /nix/store/hq9nk61nxqym59dknykxqqnsmynwziln-env/lib --start-group -lgcc -lgcc_eh -lc --end-group /nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/crtendS.o /nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/crtn.o
COLLECT_GCC_OPTIONS='-O2' '-D' '_FORTIFY_SOURCE=2' '-fstack-protector-strong' '--param=ssp-buffer-size=4' '-fno-strict-overflow' '-Wformat=1' '-Wformat-security' '-Werror=format-security' '-fPIC' '-v' '-static-pie' '-o' './main' '-B' '/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib' '-B' '/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib/' '-idirafter' '/nix/store/9kj4zgykka9ypm1wzvhngs7lcx951lm7-glibc-2.32-40-dev/include' '-idirafter' '/nix/store/8dbr91p4rmf902dd0bjwgzjxz7wslda3-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed' '-B' '/nix/store/rgybqkxfkajlmblix7sfcr0jlsj41r8y-gcc-wrapper-10.2.0/bin/' '-frandom-seed=hq9nk61nxq' '-isystem' '/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include' '-isystem' '/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include' '-isystem' '/nix/store/xcdw6br5h78yxydr4wgig6x106232b35-bash-interactive-4.4-p23-dev/include' '-isystem' '/nix/store/k8n8g1x19f1vaffcn5bnyryyfn372c0y-libseccomp-2.5.1-dev/include' '-L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib' '-L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib' '-L/nix/store/vax4qgfx7ddi5f08dc05yrvpgld2g3kz-glibc-2.32-40-static/lib' '-L/nix/store/wa789v2wim0p4xrfgpd99lcla651rhvl-libseccomp-2.5.1-lib/lib' '-L/nix/store/pkg5q9irs9z2aviq8p0f99i05rm5wbyn-glibc-2.32-40/lib' '-L/nix/store/i4pd9p1l8yhz63vff66rfa4bd353lqq7-gcc-10.2.0-lib/lib' '-mtune=generic' '-march=x86-64' '-fcommon'

```
