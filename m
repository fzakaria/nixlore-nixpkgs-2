From: "supersven" <supersven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MIPS cross GCC fails to build
Date: Mon, 16 Nov 2020 09:39:33 +0000
Message-ID: <103959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103959
X-GitHub-Login: supersven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Building `gcc` via `pkgsCross.fuloongminipc.gcc` fails.
```
...
configure: creating cache ./config.cache
checking build system type... x86_64-unknown-linux-gnu
checking host system type... mipsel-unknown-linux-gnu
checking for --enable-version-specific-runtime-libs... no
checking for a BSD-compatible install... /nix/store/kv03qrgw1l3lf7zrhvak22g891lba3k3-coreutils-8.32/bin/install -c
checking for gawk... gawk
checking for mipsel-unknown-linux-gnu-ar... mipsel-unknown-linux-gnu-ar
checking for mipsel-unknown-linux-gnu-lipo... mipsel-unknown-linux-gnu-lipo
checking for mipsel-unknown-linux-gnu-nm... /build/build/./gcc/nm
checking for mipsel-unknown-linux-gnu-ranlib... mipsel-unknown-linux-gnu-ranlib
checking for mipsel-unknown-linux-gnu-strip... mipsel-unknown-linux-gnu-strip
checking whether ln -s works... yes
checking for mipsel-unknown-linux-gnu-gcc... /build/build/./gcc/xgcc -B/build/build/./gcc/
mv -f .deps/marshall.Tpo .deps/marshall.Plo
checking for suffix of object files... libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I../../gcc-9.3.0/libcc1 -I ../../gcc-9.3.0/libcc1/../include -I ../../gcc-9.3.0/libcc1/../libgcc -I ../gcc -I../../gcc-9.3.0/libcc1/../gcc -I/nix/store/baj98ar0764zvvkzzjfsxvcf5phh1qdy-gmp-6.2.0-dev/include -I/nix/store/0yfxyy85k32560nsbxf8cp0n3m0wdgm0-mpfr-4.1.0-dev/include -I/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/include -W -Wall -fvisibility=hidden -g -O2 -MT connection.lo -MD -MP -MF .deps/connection.Tpo -c ../../gcc-9.3.0/libcc1/connection.cc -o connection.o >/dev/null 2>&1
configure: error: in `/build/build/mipsel-unknown-linux-gnu/libgcc':
configure: error: cannot compute suffix of object files: cannot compile
See `config.log' for more details
make[1]: *** [Makefile:11197: configure-target-libgcc] Error 1
make[1]: *** Waiting for unfinished jobs....
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I../../gcc-9.3.0/libcc1 -I ../../gcc-9.3.0/libcc1/../include -I ../../gcc-9.3.0/libcc1/../libgcc -I ../gcc -I../../gcc-9.3.0/libcc1/../gcc -I/nix/store/baj98ar0764zvvkzzjfsxvcf5phh1qdy-gmp-6.2.0-dev/include -I/nix/store/0yfxyy85k32560nsbxf8cp0n3m0wdgm0-mpfr-4.1.0-dev/include -I/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/include -W -Wall -fvisibility=hidden -g -O2 -MT findcomp.lo -MD -MP -MF .deps/findcomp.Tpo -c ../../gcc-9.3.0/libcc1/findcomp.cc -o findcomp.o >/dev/null 2>&1
mv -f .deps/connection.Tpo .deps/connection.Plo
mv -f .deps/findcomp.Tpo .deps/findcomp.Plo
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I../../gcc-9.3.0/libcc1 -I ../../gcc-9.3.0/libcc1/../include -I ../../gcc-9.3.0/libcc1/../libgcc -I ../gcc -I../../gcc-9.3.0/libcc1/../gcc -I/nix/store/baj98ar0764zvvkzzjfsxvcf5phh1qdy-gmp-6.2.0-dev/include -I/nix/store/0yfxyy85k32560nsbxf8cp0n3m0wdgm0-mpfr-4.1.0-dev/include -I/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/include -W -Wall -fvisibility=hidden -g -O2 -MT libcc1.lo -MD -MP -MF .deps/libcc1.Tpo -c ../../gcc-9.3.0/libcc1/libcc1.cc -o libcc1.o >/dev/null 2>&1
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I../../gcc-9.3.0/libcc1 -I ../../gcc-9.3.0/libcc1/../include -I ../../gcc-9.3.0/libcc1/../libgcc -I ../gcc -I../../gcc-9.3.0/libcc1/../gcc -I ../../gcc-9.3.0/libcc1/../gcc/c-family -I ../../gcc-9.3.0/libcc1/../libcpp/include -I ../../gcc-9.3.0/libcc1/../gcc/c -I/nix/store/baj98ar0764zvvkzzjfsxvcf5phh1qdy-gmp-6.2.0-dev/include -I/nix/store/0yfxyy85k32560nsbxf8cp0n3m0wdgm0-mpfr-4.1.0-dev/include -I/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/include -W -Wall -fvisibility=hidden -g -O2 -MT libcc1plugin.lo -MD -MP -MF .deps/libcc1plugin.Tpo -c ../../gcc-9.3.0/libcc1/libcc1plugin.cc -o libcc1plugin.o >/dev/null 2>&1
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I../../gcc-9.3.0/libcc1 -I ../../gcc-9.3.0/libcc1/../include -I ../../gcc-9.3.0/libcc1/../libgcc -I ../gcc -I../../gcc-9.3.0/libcc1/../gcc -I/nix/store/baj98ar0764zvvkzzjfsxvcf5phh1qdy-gmp-6.2.0-dev/include -I/nix/store/0yfxyy85k32560nsbxf8cp0n3m0wdgm0-mpfr-4.1.0-dev/include -I/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/include -W -Wall -fvisibility=hidden -g -O2 -MT libcp1.lo -MD -MP -MF .deps/libcp1.Tpo -c ../../gcc-9.3.0/libcc1/libcp1.cc -o libcp1.o >/dev/null 2>&1
mv -f .deps/libcc1.Tpo .deps/libcc1.Plo
mv -f .deps/libcc1plugin.Tpo .deps/libcc1plugin.Plo
/nix/store/pmrhk324fkidrm5ffd5jckb21s9zys6r-bash-4.4-p23/bin/bash ./libtool --tag=CXX   --mode=link g++ -W -Wall  -fvisibility=hidden -g -O2 -module -export-symbols ../../gcc-9.3.0/libcc1/libcc1plugin.sym  -Xcompiler '-static-libstdc++' -Xcompiler '-static-libgcc' -o libcc1plugin.la -rpath /nix/store/4mdxz6mka6q4la2z2hswcq9s6ib7akcf-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.3.0/lib/gcc/mipsel-unknown-linux-gnu/9.3.0/plugin libcc1plugin.lo callbacks.lo connection.lo marshall.lo   -Wc,../libiberty/pic/libiberty.a
libtool: link: g++  -fPIC -DPIC -shared -nostdlib /nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib/crti.o /nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtbeginS.o  .libs/libcc1plugin.o .libs/callbacks.o .libs/connection.o .libs/marshall.o   -Wl,-rpath -Wl,/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64 -L/nix/store/929krjhxrkjifzlq0j76inray1bgkwwy-gettext-0.21/lib -L/nix/store/cd54crzq54qnh8sr27gnkk7zkd3cd8wn-gmp-6.2.0/lib -L/nix/store/c8gwc60c6b46i6cpvpv3npask87g8hf0-mpfr-4.1.0/lib -L/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/lib -L/nix/store/ydk9wsyijj53lghy8afgf1hmcmk32gpp-libelf-0.8.13/lib -L/nix/store/v5b6wpivsw4cm0zcqbc173jvpm3dy3an-isl-0.17.1/lib -L/nix/store/ghrisqgvmz8blq4i9g0cqas1s3p0glx7-zlib-1.2.11/lib -L/nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib -L/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib -L/nix/store/lfl1davviy5mai3g80mpy2gkb97rh9j5-gcc-wrapper-9.3.0/bin -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0 -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../lib64 -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../.. /nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64/libstdc++.so -lm -lc -lgcc_s /nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtendS.o /nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib/crtn.o  -static-libstdc++ -static-libgcc ../libiberty/pic/libiberty.a   -Wl,-soname -Wl,libcc1plugin.so.0 -Wl,-retain-symbols-file -Wl,../../gcc-9.3.0/libcc1/libcc1plugin.sym -o .libs/libcc1plugin.so.0.0.0
mv -f .deps/libcp1.Tpo .deps/libcp1.Plo
/nix/store/pmrhk324fkidrm5ffd5jckb21s9zys6r-bash-4.4-p23/bin/bash ./libtool --tag=CXX   --mode=link g++ -W -Wall  -fvisibility=hidden -g -O2 -module -export-symbols ../../gcc-9.3.0/libcc1/libcc1.sym  -Xcompiler '-static-libstdc++' -Xcompiler '-static-libgcc' -o libcc1.la -rpath /nix/store/4mdxz6mka6q4la2z2hswcq9s6ib7akcf-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.3.0/lib/../lib64 findcomp.lo libcc1.lo libcp1.lo names.lo callbacks.lo connection.lo marshall.lo    -Wc,../libiberty/pic/libiberty.a
libtool: link: (cd ".libs" && rm -f "libcc1plugin.so.0" && ln -s "libcc1plugin.so.0.0.0" "libcc1plugin.so.0")
libtool: link: (cd ".libs" && rm -f "libcc1plugin.so" && ln -s "libcc1plugin.so.0.0.0" "libcc1plugin.so")
libtool: link: ar rc .libs/libcc1plugin.a  libcc1plugin.o callbacks.o connection.o marshall.o
libtool: link: ranlib .libs/libcc1plugin.a
libtool: link: ( cd ".libs" && rm -f "libcc1plugin.la" && ln -s "../libcc1plugin.la" "libcc1plugin.la" )
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I../../gcc-9.3.0/libcc1 -I ../../gcc-9.3.0/libcc1/../include -I ../../gcc-9.3.0/libcc1/../libgcc -I ../gcc -I../../gcc-9.3.0/libcc1/../gcc -I ../../gcc-9.3.0/libcc1/../gcc/c-family -I ../../gcc-9.3.0/libcc1/../libcpp/include -I ../../gcc-9.3.0/libcc1/../gcc/cp -I/nix/store/baj98ar0764zvvkzzjfsxvcf5phh1qdy-gmp-6.2.0-dev/include -I/nix/store/0yfxyy85k32560nsbxf8cp0n3m0wdgm0-mpfr-4.1.0-dev/include -I/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/include -W -Wall -fvisibility=hidden -g -O2 -MT libcp1plugin.lo -MD -MP -MF .deps/libcp1plugin.Tpo -c ../../gcc-9.3.0/libcc1/libcp1plugin.cc -o libcp1plugin.o >/dev/null 2>&1
libtool: link: g++  -fPIC -DPIC -shared -nostdlib /nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib/crti.o /nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtbeginS.o  .libs/findcomp.o .libs/libcc1.o .libs/libcp1.o .libs/names.o .libs/callbacks.o .libs/connection.o .libs/marshall.o   -Wl,-rpath -Wl,/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64 -L/nix/store/929krjhxrkjifzlq0j76inray1bgkwwy-gettext-0.21/lib -L/nix/store/cd54crzq54qnh8sr27gnkk7zkd3cd8wn-gmp-6.2.0/lib -L/nix/store/c8gwc60c6b46i6cpvpv3npask87g8hf0-mpfr-4.1.0/lib -L/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/lib -L/nix/store/ydk9wsyijj53lghy8afgf1hmcmk32gpp-libelf-0.8.13/lib -L/nix/store/v5b6wpivsw4cm0zcqbc173jvpm3dy3an-isl-0.17.1/lib -L/nix/store/ghrisqgvmz8blq4i9g0cqas1s3p0glx7-zlib-1.2.11/lib -L/nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib -L/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib -L/nix/store/lfl1davviy5mai3g80mpy2gkb97rh9j5-gcc-wrapper-9.3.0/bin -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0 -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../lib64 -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../.. /nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64/libstdc++.so -lm -lc -lgcc_s /nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtendS.o /nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib/crtn.o  -static-libstdc++ -static-libgcc ../libiberty/pic/libiberty.a   -Wl,-soname -Wl,libcc1.so.0 -Wl,-retain-symbols-file -Wl,../../gcc-9.3.0/libcc1/libcc1.sym -o .libs/libcc1.so.0.0.0
libtool: link: (cd ".libs" && rm -f "libcc1.so.0" && ln -s "libcc1.so.0.0.0" "libcc1.so.0")
libtool: link: (cd ".libs" && rm -f "libcc1.so" && ln -s "libcc1.so.0.0.0" "libcc1.so")
libtool: link: ar rc .libs/libcc1.a  findcomp.o libcc1.o libcp1.o names.o callbacks.o connection.o marshall.o
libtool: link: ranlib .libs/libcc1.a
libtool: link: ( cd ".libs" && rm -f "libcc1.la" && ln -s "../libcc1.la" "libcc1.la" )
mv -f .deps/libcp1plugin.Tpo .deps/libcp1plugin.Plo
/nix/store/pmrhk324fkidrm5ffd5jckb21s9zys6r-bash-4.4-p23/bin/bash ./libtool --tag=CXX   --mode=link g++ -W -Wall  -fvisibility=hidden -g -O2 -module -export-symbols ../../gcc-9.3.0/libcc1/libcp1plugin.sym  -Xcompiler '-static-libstdc++' -Xcompiler '-static-libgcc' -o libcp1plugin.la -rpath /nix/store/4mdxz6mka6q4la2z2hswcq9s6ib7akcf-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.3.0/lib/gcc/mipsel-unknown-linux-gnu/9.3.0/plugin libcp1plugin.lo callbacks.lo connection.lo marshall.lo   -Wc,../libiberty/pic/libiberty.a
libtool: link: g++  -fPIC -DPIC -shared -nostdlib /nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib/crti.o /nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtbeginS.o  .libs/libcp1plugin.o .libs/callbacks.o .libs/connection.o .libs/marshall.o   -Wl,-rpath -Wl,/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64 -L/nix/store/929krjhxrkjifzlq0j76inray1bgkwwy-gettext-0.21/lib -L/nix/store/cd54crzq54qnh8sr27gnkk7zkd3cd8wn-gmp-6.2.0/lib -L/nix/store/c8gwc60c6b46i6cpvpv3npask87g8hf0-mpfr-4.1.0/lib -L/nix/store/i5zaaq71frvj8ajz4m0m5986wk85dd3j-libmpc-1.2.0/lib -L/nix/store/ydk9wsyijj53lghy8afgf1hmcmk32gpp-libelf-0.8.13/lib -L/nix/store/v5b6wpivsw4cm0zcqbc173jvpm3dy3an-isl-0.17.1/lib -L/nix/store/ghrisqgvmz8blq4i9g0cqas1s3p0glx7-zlib-1.2.11/lib -L/nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib -L/nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib -L/nix/store/lfl1davviy5mai3g80mpy2gkb97rh9j5-gcc-wrapper-9.3.0/bin -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0 -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../../../lib64 -L/nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/../../.. /nix/store/xbwr3krv4kkyv5h8ici7vkpnsx5w3cv3-gcc-9.3.0-lib/lib/../lib64/libstdc++.so -lm -lc -lgcc_s /nix/store/7pbpvj73ixxgblzyzwqdajavhfb9hidc-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/crtendS.o /nix/store/2wrfwfdpklhaqhjxgq6yd257cagdxgph-glibc-2.32/lib/crtn.o  -static-libstdc++ -static-libgcc ../libiberty/pic/libiberty.a   -Wl,-soname -Wl,libcp1plugin.so.0 -Wl,-retain-symbols-file -Wl,../../gcc-9.3.0/libcc1/libcp1plugin.sym -o .libs/libcp1plugin.so.0.0.0
libtool: link: (cd ".libs" && rm -f "libcp1plugin.so.0" && ln -s "libcp1plugin.so.0.0.0" "libcp1plugin.so.0")
libtool: link: (cd ".libs" && rm -f "libcp1plugin.so" && ln -s "libcp1plugin.so.0.0.0" "libcp1plugin.so")
libtool: link: ar rc .libs/libcp1plugin.a  libcp1plugin.o callbacks.o connection.o marshall.o
libtool: link: ranlib .libs/libcp1plugin.a
libtool: link: ( cd ".libs" && rm -f "libcp1plugin.la" && ln -s "../libcp1plugin.la" "libcp1plugin.la" )
make[3]: Leaving directory '/build/build/libcc1'
make[2]: Leaving directory '/build/build/libcc1'
make[1]: Leaving directory '/build/build'
make: *** [Makefile:936: all] Error 2
note: keeping build directory '/tmp/nix-build-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.3.0.drv-1'
builder for '/nix/store/afmqz5abj38kn2sh9liwbvk5ag1j86gn-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/zi7c011x7nb99hla93qvkwpkw61vqy9b-mipsel-unknown-linux-gnu-stage-static-gcc-debug-wrapper-9.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1xn0fk3qyj02mgp2lcrd8g6ib76lbj7y-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g7k599qngbaqb6hrbgvi790z8d72c7li-glibc-2.32-mipsel-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hpp1s34csdysyxzcml43ksws9f0p6y03-gcc-debug-wrapper-9.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hpp1s34csdysyxzcml43ksws9f0p6y03-gcc-debug-wrapper-9.3.0.drv' failed
```
**To Reproduce**
```
nix-shell "<nixpkgs>" -A pkgsCross.fuloongminipc.gcc
```
**Expected behavior**

GCC builds without errors.

**Additional context**

I think this is at least similar to  #77732 . I've opened a new ticket to make sure that different analyses paths don't mix up.

On Hydra: https://hydra.nixos.org/job/nixpkgs/cross-trunk/fuloongminipc.buildPackages.gcc.x86_64-linux

Full build log: https://gist.github.com/supersven/cb296a7a66824dadd0e4f4a1599e5568

nix-build-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.3.0.drv-2/build/mipsel-unknown-linux-gnu/libgcc/config.log : https://gist.github.com/supersven/36710dfcb2705e8a08b0a226371a485e

**Metadata**
```
[sven@colossus:~/src/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 20.03.3231.0bf298df24f (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.3231.0bf298df24f"`
 - channels(sven): `"unstable-20.09pre239415.fcd447bfed5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Please note that this issue also happens with a local `nixpkgs` master branch.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103959
