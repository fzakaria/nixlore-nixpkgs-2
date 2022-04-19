From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/adapters.nix: disable stackprotector hardening on 64-bit powerpc during static-only stages of stdenv bootstrap
Date: Tue, 19 Apr 2022 00:28:01 +0000
Message-ID: <168983.c1101878873@nixpkgs.nixlore.dev>
In-Reply-To: <168983@nixpkgs.nixlore.dev>
References: <168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168983#issuecomment-1101878873
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, here is the error produced without this patch, when attempting to build stdenv on powerpc64le:
```
/tmp/nix-build-gcc-10.3.0.drv-0/build/./prev-gcc/xg++ -B/tmp/nix-build-gcc-10.3.0.drv-0/build/./prev-gcc/ -B/nix/store/71nhr4dkaz9qhs6bbcw16nba6znbqrlk-gcc-10.3.0/powerpc64le-unknown-linux-gnu/bin/ -nostdinc++ -B/tmp/nix-build-gcc-10.3.0.drv-0/build/prev-powerpc64le-unknown-linux-gnu/libstdc++-v3/src/.libs -B/tmp/nix-build-gcc-10.3.0.drv-0/build/prev-powerpc64le-unknown-linux-gnu/libstdc++-v3/libsupc++/.libs  -I/tmp/nix-build-gcc-10.3.0.drv-0/build/prev-powerpc64le-unknown-linux-gnu/libstdc++-v3/include/powerpc64le-unknown-linux-gnu  -I/tmp/nix-build-gcc-10.3.0.drv-0/build/prev-powerpc64le-unknown-linux-gnu/libstdc++-v3/include  -I/tmp/nix-build-gcc-10.3.0.drv-0/gcc-10.3.0/libstdc++-v3/libsupc++ -L/tmp/nix-build-gcc-10.3.0.drv-0/build/prev-powerpc64le-unknown-linux-gnu/libstdc++-v3/src/.libs -L/tmp/nix-build-gcc-10.3.0.drv-0/build/prev-powerpc64le-unknown-linux-gnu/libstdc++-v3/libsupc++/.libs -no-pie   -O2 -I/nix/store/3mj7jzjxsfka79k829fr6bm4hkqs8cxp-glibc-2.33-108-dev/include -B/nix/store/706d6wqhp0naf3f4csbkjcfjdr94w5fb-glibc-2.33-108/lib/ -idirafter /nix/store/3mj7jzjxsfka79k829fr6bm4hkqs8cxp-glibc-2.33-108-dev/include -idirafter /nix/store/4l3890s1hjrf8nq7r5lcfciamywivrcz-bootstrap-tools/lib/gcc/powerpc64le-unknown-linux-gnu/10.3.0/include-fixed -Wl,-rpath,/nix/store/4b3vj6zdrs3c05dg8wgq4dkd349hw6cl-gcc-10.3.0-lib/lib -Wl,-L/nix/store/706d6wqhp0naf3f4csbkjcfjdr94w5fb-glibc-2.33-108/lib -Wl,-rpath -Wl,/nix/store/706d6wqhp0naf3f4csbkjcfjdr94w5fb-glibc-2.33-108/lib -Wl,-dynamic-linker=/nix/store/706d6wqhp0naf3f4csbkjcfjdr94w5fb-glibc-2.33-108/lib/ld64.so.2 -fno-checking -gtoggle -DIN_GCC     -fno-exceptions -fno-rtti -fasynchronous-unwind-tables -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wno-error=format-diag -Wmissing-format-attribute -Woverloaded-virtual -pedantic -Wno-long-long -Wno-variadic-macros -Wno-overlength-strings   -DHAVE_CONFIG_H -static-libstdc++ -static-libgcc -O2 -I/nix/store/3mj7jzjxsfka79k829fr6bm4hkqs8cxp-glibc-2.33-108-dev/include -B/nix/store/706d6wqhp0naf3f4csbkjcfjdr94w5fb-glibc-2.33-108/lib/ -idirafter /nix/store/3mj7jzjxsfka79k829fr6bm4hkqs8cxp-glibc-2.33-108-dev/include -idirafter /nix/store/4l3890s1hjrf8nq7r5lcfciamywivrcz-bootstrap-tools/lib/gcc/powerpc64le-unknown-linux-gnu/10.3.0/include-fixed -Wl,-rpath,/nix/store/4b3vj6zdrs3c05dg8wgq4dkd349hw6cl-gcc-10.3.0-lib/lib -Wl,-L/nix/store/706d6wqhp0naf3f4csbkjcfjdr94w5fb-glibc-2.33-108/lib -Wl,-rpath -Wl,/nix/store/706d6wqhp0naf3f4csbkjcfjdr94w5fb-glibc-2.33-108/lib -Wl,-dynamic-linker=/nix/store/706d6wqhp0naf3f4csbkjcfjdr94w5fb-glibc-2.33-108/lib/ld64.so.2 -o cc1plus \
 cp/cp-lang.o c-family/stub-objc.o cp/call.o cp/class.o cp/constexpr.o cp/constraint.o cp/coroutines.o cp/cp-gimplify.o cp/cp-objcp-common.o cp/cp-ubsan.o cp/cvt.o cp/cxx-pretty-print.o cp/decl.o cp/decl2.o cp/dump.o cp/error.o cp/except.o cp/expr.o cp/friend.o cp/init.o cp/lambda.o cp/lex.o cp/logic.o cp/mangle.o cp/method.o cp/name-lookup.o cp/optimize.o cp/parser.o cp/pt.o cp/ptree.o cp/rtti.o cp/search.o cp/semantics.o cp/tree.o cp/typeck.o cp/typeck2.o cp/vtable-class-hierarchy.o attribs.o incpath.o c-family/c-common.o c-family/c-cppbuiltin.o c-family/c-dump.o c-family/c-format.o c-family/c-gimplify.o c-family/c-indentation.o c-family/c-lex.o c-family/c-omp.o c-family/c-opts.o c-family/c-pch.o c-family/c-ppoutput.o c-family/c-pragma.o c-family/c-pretty-print.o c-family/c-semantics.o c-family/c-ada-spec.o c-family/c-ubsan.o c-family/known-headers.o c-family/c-attribs.o c-family/c-warn.o c-family/c-spellcheck.o glibc-c.o rs6000-c.o cc1plus-checksum.o libbackend.a main.o libcommon-target.a libcommon.a ../libcpp/libcpp.a ../libdecnumber/libdecnumber.a libcommon.a ../libcpp/libcpp.a   ../libbacktrace/.libs/libbacktrace.a ../libiberty/libiberty.a ../libdecnumber/libdecnumber.a  -L/nix/store/cs8sl46d767c2iwdc6hhmhfvqa1qgvxl-isl-0.20/lib -lisl -L/nix/store/m4x8d7n3qhzkb7myrjj0xml949024qg4-gmp-6.2.1/lib -L/nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib -L/nix/store/maiv2qjy201z8a5qrk726ayrcw0wrmqc-libmpc-1.2.1/lib -lmpc -lmpfr -lgmp -rdynamic -ldl  -lz
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mpfr-gmp.o):(.toc+0x8): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mpfr-gmp.o):(.toc+0x8): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(add1.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(add_ui.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(div.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(div_ui.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mul.o):(.toc+0x0): more undefined references to `__stack_chk_guard' follow
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(add1.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(add_ui.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(div.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(div_ui.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mul.o):(.toc+0x0): more undefined references to `__stack_chk_guard' follow
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mpfr-gmp.o):(.toc+0x8): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(add1.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(add_ui.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(div.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(div_ui.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mul.o):(.toc+0x0): more undefined references to `__stack_chk_guard' follow
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mpfr-gmp.o):(.toc+0x8): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(add1.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(add_ui.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(div.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(div_ui.o):(.toc+0x0): undefined reference to `__stack_chk_guard'
/nix/store/3icagz57flqg7z2dpihj4gadb8ng2xdv-binutils-2.35.2/bin/ld: /nix/store/9irfh44zfaadfv77mn306wnkbglf914s-mpfr-4.1.0/lib/libmpfr.a(mul.o):(.toc+0x0): more undefined references to `__stack_chk_guard' follow
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-10.3.0/gcc/lto/Make-lang.in:92: lto-dump] Error 1
make[3]: *** Waiting for unfinished jobs....
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-10.3.0/gcc/lto/Make-lang.in:88: lto1] Error 1
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-10.3.0/gcc/c/Make-lang.in:85: cc1] Error 1
collect2: error: ld returned 1 exit status
make[3]: *** [../../gcc-10.3.0/gcc/cp/Make-lang.in:120: cc1plus] Error 1
rm gcc.pod
make[3]: Leaving directory '/tmp/nix-build-gcc-10.3.0.drv-0/build/gcc'
make[2]: *** [Makefile:4781: all-stage2-gcc] Error 2
make[2]: Leaving directory '/tmp/nix-build-gcc-10.3.0.drv-0/build'
make[1]: *** [Makefile:22323: stage2-bubble] Error 2
make[1]: Leaving directory '/tmp/nix-build-gcc-10.3.0.drv-0/build'
make: *** [Makefile:22527: bootstrap] Error 2
error: builder for '/nix/store/4l5vnd2587bpgkmi9mxla22cgzpnfl3r-gcc-10.3.0.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/mnzzn7zd0fvidip7fcmfbsc76fsh59hs-bootstrap-stage4-gcc-wrapper-10.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2gsv3z2cw9jqvb1xv43vy0w6mm5z1mby-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6x2yb6rrk86hhiv4yvdi0gpfl208qw9w-hello-2.12.drv' failed to build
```
