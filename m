From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Tue, 02 Feb 2021 00:05:36 +0000
Message-ID: <111616.c771247040@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-771247040
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll probably need a staging jobset for this: the last glibc bumps (#95089, #79391, #66528) had a noticeable fallout.

Bootstrapping seems broken with this currently.

```
error: --- Error --- nix-daemon
builder for '/nix/store/qipkn62khbv846i0hw39bnkabvl5941l-gcc-10.2.0.drv' failed with exit code 2; last 10 log lines:
  /build/build/./gcc/xgcc -B/build/build/./gcc/ -O2 -I/nix/store/aifxjblpg34q1h1pxc4z5y7lckyas85k-glibc-2.33-0-dev/include -B/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib/ -idirafter /nix/store/aifxjblpg34q1h1pxc4z5y7lckyas85k-glibc-2.33-0-dev/include -idirafter /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/lib/gcc/x86_64-unknown-linux-gnu/8.3.0/include-fixed -Wl,-rpath,/nix/store/50l7bhzcb3v7w2g9xck922f74gjcw93i-gcc-10.2.0-lib/lib -Wl,-L/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib -Wl,-rpath -Wl,/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib -Wl,-dynamic-linker=/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib/ld-linux-x86-64.so.2   -fno-checking -O2  -O2 -I/nix/store/aifxjblpg34q1h1pxc4z5y7lckyas85k-glibc-2.33-0-dev/include -B/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib/ -idirafter /nix/store/aifxjblpg34q1h1pxc4z5y7lckyas85k-glibc-2.33-0-dev/include -idirafter /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/lib/gcc/x86_64-unknown-linux-gnu/8.3.0/include-fixed -Wl,-rpath,/nix/store/50l7bhzcb3v7w2g9xck922f74gjcw93i-gcc-10.2.0-lib/lib -Wl,-L/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib -Wl,-rpath -Wl,/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib -Wl,-dynamic-linker=/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib/ld-linux-x86-64.so.2 -DIN_GCC    -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wno-format -Wstrict-prototypes -Wmissing-prototypes -Wold-style-definition  -isystem ./include   -fpic -mlong-double-80 -DUSE_ELF_SYMVER  -g -DIN_LIBGCC2 -fbuilding-libgcc -fno-stack-protector  -shared -nodefaultlibs -Wl,--soname=libgcc_s.so.1 -Wl,--version-script=libgcc.map -o ./libgcc_s.so.1.tmp -O2 -I/nix/store/aifxjblpg34q1h1pxc4z5y7lckyas85k-glibc-2.33-0-dev/include -B/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib/ -idirafter /nix/store/aifxjblpg34q1h1pxc4z5y7lckyas85k-glibc-2.33-0-dev/include -idirafter /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/lib/gcc/x86_64-unknown-linux-gnu/8.3.0/include-fixed -Wl,-rpath,/nix/store/50l7bhzcb3v7w2g9xck922f74gjcw93i-gcc-10.2.0-lib/lib -Wl,-L/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib -Wl,-rpath -Wl,/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib -Wl,-dynamic-linker=/nix/store/jgqnaxnyynci109rhxihys0sx6r1b9hy-glibc-2.33-0/lib/ld-linux-x86-64.so.2 -B./ _muldi3_s.o _negdi2_s.o _lshrdi3_s.o _ashldi3_s.o _ashrdi3_s.o _cmpdi2_s.o _ucmpdi2_s.o _clear_cache_s.o _trampoline_s.o __main_s.o _absvsi2_s.o _absvdi2_s.o _addvsi3_s.o _addvdi3_s.o _subvsi3_s.o _subvdi3_s.o _mulvsi3_s.o _mulvdi3_s.o _negvsi2_s.o _negvdi2_s.o _ctors_s.o _ffssi2_s.o _ffsdi2_s.o _clz_s.o _clzsi2_s.o _clzdi2_s.o _ctzsi2_s.o _ctzdi2_s.o _popcount_tab_s.o _popcountsi2_s.o _popcountdi2_s.o _paritysi2_s.o _paritydi2_s.o _powisf2_s.o _powidf2_s.o _powixf2_s.o _mulhc3_s.o _mulsc3_s.o _muldc3_s.o _mulxc3_s.o _divhc3_s.o _divsc3_s.o _divdc3_s.o _divxc3_s.o _bswapsi2_s.o _bswapdi2_s.o _clrsbsi2_s.o _clrsbdi2_s.o _fixunssfsi_s.o _fixunsdfsi_s.o _fixunsxfsi_s.o _fixsfdi_s.o _fixdfdi_s.o _fixxfdi_s.o _fixunssfdi_s.o _fixunsdfdi_s.o _fixunsxfdi_s.o _floatdisf_s.o _floatdidf_s.o _floatdixf_s.o _floatundisf_s.o _floatundidf_s.o _floatundixf_s.o _divdi3_s.o _moddi3_s.o _divmoddi4_s.o _udivdi3_s.o _umoddi3_s.o _udivmoddi4_s.o _udiv_w_sdiv_s.o cpuinfo_s.o sfp-exceptions_s.o addtf3_s.o divtf3_s.o multf3_s.o negtf2_s.o subtf3_s.o unordtf2_s.o fixtfsi_s.o fixunstfsi_s.o floatsitf_s.o floatunsitf_s.o fixtfdi_s.o fixunstfdi_s.o floatditf_s.o floatunditf_s.o fixtfti_s.o fixunstfti_s.o floattitf_s.o floatuntitf_s.o extendsftf2_s.o extenddftf2_s.o extendxftf2_s.o trunctfsf2_s.o trunctfdf2_s.o trunctfxf2_s.o getf2_s.o letf2_s.o eqtf2_s.o _divtc3_s.o _multc3_s.o _powitf2_s.o enable-execute-stack_s.o unwind-dw2_s.o unwind-dw2-fde-dip_s.o unwind-sjlj_s.o unwind-c_s.o emutls_s.o libgcc.a -lc && rm -f ./libgcc_s.so && if [ -f ./libgcc_s.so.1 ]; then mv -f ./libgcc_s.so.1 ./libgcc_s.so.1.backup; else true; fi && mv ./libgcc_s.so.1.tmp ./libgcc_s.so.1 && (echo "/* GNU ld script"; echo "   Use the shared library, but some functions are only in"; echo "   the static library.  */"; echo "GROUP ( libgcc_s.so.1 -lgcc )" ) > ./libgcc_s.so
  /nix/store/58nv799ffwvrcql2l4x7sqzb33d054pc-binutils-2.36/bin/ld: /build/build/./gcc/liblto_plugin.so: error loading plugin: /nix/store/xfd2dkxg0ha8z3a517ag2jvf6gwnplim-bootstrap-stage0-glibc/lib/libc.so.6: version `GLIBC_2.33' not found (required by /build/build/./gcc/liblto_plugin.so)
  collect2: error: ld returned 1 exit status
  make[3]: *** [Makefile:994: libgcc_s.so] Error 1
  make[3]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libgcc'
  make[2]: *** [Makefile:18294: all-stage1-target-libgcc] Error 2
  make[2]: Leaving directory '/build/build'
  make[1]: *** [Makefile:22554: stage1-bubble] Error 2
  make[1]: Leaving directory '/build/build'
  make: *** [Makefile:23445: profiledbootstrap] Error 2
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/s5igyqhv1khf7pvgzq70pxjqxpr4avg5-bootstrap-stage4-gcc-wrapper-10.2.0.drv' failed to build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/sjc6ygmqh1jnrgky3a0snbz8fv3wdc9j-bash-4.4-p23.drv' failed to build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/hmpk5in1v62wbv682kp31jai5c1ik1x5-bootstrap-stage4-stdenv-linux.drv' failed to build
error: --- Error --------------------------------------------------------------------------------------------------------- nix-build
1 dependencies of derivation '/nix/store/4mnw6mkkq3gcdiv4y4la7kq7s8i9r1x0-binutils-wrapper-2.36.drv' failed to build
```

It seems to expect `/nix/store/xfd2dkxg0ha8z3a517ag2jvf6gwnplim-bootstrap-stage0-glibc/lib/libc.so.6` to be glibc 2.33, but checking with `ldd` I see that it's 2.32-35:
```
❯ ldd /nix/store/xfd2dkxg0ha8z3a517ag2jvf6gwnplim-bootstrap-stage0-glibc/lib/libc.so.6
        /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.27/lib/ld-linux-x86-64.so.2 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib64/ld-linux-x86-64.so.2 (0x00007f18d165e000)
        linux-vdso.so.1 (0x00007fff03fc9000)
```

Not sure how to get around this
