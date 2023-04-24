From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.aarch64-android.gcc12Stdenv.cc`
Date: Mon, 24 Apr 2023 07:39:37 +0000
Message-ID: <227920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227920
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
nix-build -E 'with import <nixpkgs> { }; pkgs.pkgsCross.aarch64-android.gcc12Stdenv.cc'
```
### Build log
```
[...]
mv -f .deps/libcp1plugin.Tpo .deps/libcp1plugin.Plo
/nix/store/zlf0f88vj30sc7567b80l52d19pbdmy2-bash-5.2-p15/bin/bash ./libtool --tag=CXX   --mode=link g++ -W -Wall  -fvisibility=hidden -fcf-protection  -g -O2 -module -export-symbols ../../gcc-12.2.0/libcc1/libcp1plugin.sym  -Xcompiler '-static-libstdc++' -Xcompiler '-static-libgcc' -o libcp1plugin.la -rpath /nix/store/2gmz7q7r10v9jca8hkpzjxg8mlyhvqj6-aarch64-unknown-linux-android-stage-final-gcc-12.2.0/lib/gcc/aarch64-unknown-linux-android/12.2.0/plugin libcp1plugin.lo context.lo callbacks.lo connection.lo marshall.lo   -Wc,../libiberty/pic/libiberty.a 
libtool: link: g++  -fPIC -DPIC -shared -nostdlib /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/crti.o /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtbeginS.o  .libs/libcp1plugin.o .libs/context.o .libs/callbacks.o .libs/connection.o .libs/marshall.o   -Wl,-rpath -Wl,/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/../lib64 -L/nix/store/rvw19191b3w7z0q99r0qnl5gwp3jr8n2-gettext-0.21/lib -L/nix/store/wy0incigsdz3nai26lxmn9ibchnb0qd6-libxcrypt-4.4.33/lib -L/nix/store/q7ax2400mx46afnkcbfxfjddzgl4ck44-gmp-with-cxx-6.2.1/lib -L/nix/store/26l32fkxgrvjffx2fw4p9a0swmc99k9b-mpfr-4.2.0/lib -L/nix/store/5i8lwbk3c0dpmgj1gmymljjp5f7pfmvv-libmpc-1.3.1/lib -L/nix/store/1baqd0c2bwi0inn5qry2llsd7vgd6835-isl-0.20/lib -L/nix/store/2ldgh1qis9p4zf8bgsdm7897gw8vv36g-zlib-1.2.13/lib -L/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0 -L/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/x86_64-unknown-linux-gnu/lib -L/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib -L/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../lib64 -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../.. /nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/../lib64/libstdc++.so -lm -lc -lgcc_s /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtendS.o /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/crtn.o  -static-libstdc++ -static-libgcc ../libiberty/pic/libiberty.a   -Wl,-soname -Wl,libcp1plugin.so.0 -Wl,-retain-symbols-file -Wl,../../gcc-12.2.0/libcc1/libcp1plugin.sym -o .libs/libcp1plugin.so.0.0.0
libtool: link: (cd ".libs" && rm -f "libcp1plugin.so.0" && ln -s "libcp1plugin.so.0.0.0" "libcp1plugin.so.0")
libtool: link: (cd ".libs" && rm -f "libcp1plugin.so" && ln -s "libcp1plugin.so.0.0.0" "libcp1plugin.so")
libtool: link: ar rc .libs/libcp1plugin.a  libcp1plugin.o context.o callbacks.o connection.o marshall.o
libtool: link: ranlib .libs/libcp1plugin.a
libtool: link: ( cd ".libs" && rm -f "libcp1plugin.la" && ln -s "../libcp1plugin.la" "libcp1plugin.la" )
make[3]: Leaving directory '/build/build/libcc1'
make[2]: Leaving directory '/build/build/libcc1'
make[1]: Leaving directory '/build/build'
make: *** [Makefile:1034: all] Error 2
error: builder for '/nix/store/vpaq78fadbp6hki48vx6ncchlwql0sif-aarch64-unknown-linux-android-stage-final-gcc-12.2.0.drv' failed with exit code 2;
       last 10 log lines:
       > libtool: link: g++  -fPIC -DPIC -shared -nostdlib /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/crti.o /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtbeginS.o  .libs/libcp1plugin.o .libs/context.o .libs/callbacks.o .libs/connection.o .libs/marshall.o   -Wl,-rpath -Wl,/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/../lib64 -L/nix/store/rvw19191b3w7z0q99r0qnl5gwp3jr8n2-gettext-0.21/lib -L/nix/store/wy0incigsdz3nai26lxmn9ibchnb0qd6-libxcrypt-4.4.33/lib -L/nix/store/q7ax2400mx46afnkcbfxfjddzgl4ck44-gmp-with-cxx-6.2.1/lib -L/nix/store/26l32fkxgrvjffx2fw4p9a0swmc99k9b-mpfr-4.2.0/lib -L/nix/store/5i8lwbk3c0dpmgj1gmymljjp5f7pfmvv-libmpc-1.3.1/lib -L/nix/store/1baqd0c2bwi0inn5qry2llsd7vgd6835-isl-0.20/lib -L/nix/store/2ldgh1qis9p4zf8bgsdm7897gw8vv36g-zlib-1.2.13/lib -L/nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0 -L/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/x86_64-unknown-linux-gnu/lib -L/nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib -L/nix/store/nlgyw2fv0cm8rkz8qm1jyw78vyif1bl9-gcc-wrapper-12.2.0/bin -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../../../lib64 -L/nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/../../.. /nix/store/g012c53brxmb0if3lpmkjwmxk74hjflh-gcc-12.2.0-lib/lib/../lib64/libstdc++.so -lm -lc -lgcc_s /nix/store/aafdki1nf49k5vxq6gx2yabiybk2bjmw-gcc-12.2.0/lib/gcc/x86_64-unknown-linux-gnu/12.2.0/crtendS.o /nix/store/1n2l5law9g3b77hcfyp50vrhhssbrj5g-glibc-2.37-8/lib/crtn.o  -static-libstdc++ -static-libgcc ../libiberty/pic/libiberty.a   -Wl,-soname -Wl,libcp1plugin.so.0 -Wl,-retain-symbols-file -Wl,../../gcc-12.2.0/libcc1/libcp1plugin.sym -o .libs/libcp1plugin.so.0.0.0
       > libtool: link: (cd ".libs" && rm -f "libcp1plugin.so.0" && ln -s "libcp1plugin.so.0.0.0" "libcp1plugin.so.0")
       > libtool: link: (cd ".libs" && rm -f "libcp1plugin.so" && ln -s "libcp1plugin.so.0.0.0" "libcp1plugin.so")
       > libtool: link: ar rc .libs/libcp1plugin.a  libcp1plugin.o context.o callbacks.o connection.o marshall.o
       > libtool: link: ranlib .libs/libcp1plugin.a
       > libtool: link: ( cd ".libs" && rm -f "libcp1plugin.la" && ln -s "../libcp1plugin.la" "libcp1plugin.la" )
       > make[3]: Leaving directory '/build/build/libcc1'
       > make[2]: Leaving directory '/build/build/libcc1'
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1034: all] Error 2
       For full logs, run 'nix log /nix/store/vpaq78fadbp6hki48vx6ncchlwql0sif-aarch64-unknown-linux-android-stage-final-gcc-12.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/iffhqg8vx6sx4rzfhjr9vi9wxkja3jni-aarch64-unknown-linux-android-stage-final-gcc-wrapper-12.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m09vjvr01bmbwhrhkr4mxh7aggbkzpdd-kernel-build-env-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jdq2dwwha86n19x1lbszs3066mkxd8m9-kernel-build-env-fhs.drv' failed to build
```
### Additional context
Also in `pkgs.pkgsCross.aarch64-android-prebuilt.gcc12Stdenv.cc`
```
[...]
checking for uchar... 
checking size of ino_t... 8
checking size of dev_t... 8
checking for ld used by GCC... ld
checking if the linker (ld) is GNU ld... yes
checking for shared library run path origin... done
checking for iconv... yes
checking for iconv declaration... 
         extern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesleft);
checking for CET support... yes
configure: updating cache ./config.cache
configure: creating ./config.status
config.status: creating Makefile
config.status: creating config.h
config.status: executing depdir commands
mkdir -p -- .deps
make[1]: Leaving directory '/build/build'
make: *** [Makefile:1034: all] Error 2
error: builder for '/nix/store/xqdibsvvqk1jhv84ad3qlzb0mihlbfv0-aarch64-unknown-linux-android-stage-final-gcc-12.2.0.drv' failed with exit code 2;
       last 10 log lines:
       >          extern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesleft);
       > checking for CET support... yes
       > configure: updating cache ./config.cache
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: creating config.h
       > config.status: executing depdir commands
       > mkdir -p -- .deps
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1034: all] Error 2
       For full logs, run 'nix log /nix/store/xqdibsvvqk1jhv84ad3qlzb0mihlbfv0-aarch64-unknown-linux-android-stage-final-gcc-12.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/hjkxpgw6lanvxhbvrj7yb9ljrbmz0b3x-aarch64-unknown-linux-android-stage-final-gcc-wrapper-12.2.0.drv' failed to build
```
### Notify maintainers

### Metadata
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11, NixOS, 23.05 (Stoat), 23.05.20230419.645bc49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227920
