From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc's include order differs between glibc and musl
Date: Fri, 07 Nov 2025 09:53:02 +0000
Message-ID: <142066.c3501577519@nixpkgs.nixlore.dev>
In-Reply-To: <142066@nixpkgs.nixlore.dev>
References: <142066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142066#issuecomment-3501577519
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it could be helpful, I found this: the `musl-gcc` wrapper provided by musl also [puts musl before GCC's headers](https://git.musl-libc.org/cgit/musl/tree/tools/musl-gcc.specs.sh). It seems to be intentional according to [this message from Rich Felker](https://gitlab.alpinelinux.org/alpine/aports/-/issues/12477#note_144768). It also seems like the GCC code above comes from Rich Felker himself (see https://github.com/richfelker/musl-cross-make/blob/master/patches/gcc-4.2.1/0001-musl.diff#L163 and the commit message of https://github.com/GregorR/musl-gcc-patches/commit/d02dbc1bf61de75509cb67f039350abdb2457300).

For reference, this is what I get for the `musl-gcc` wrapper freshly built from upstream on Arch Linux:
```console
$ /usr/local/musl/bin/musl-gcc -v -x c -E - </dev/null
Using built-in specs.
Reading specs from /usr/local/musl/lib/musl-gcc.specs
rename spec cpp_options to old_cpp_options
COLLECT_GCC=gcc
Target: x86_64-pc-linux-gnu
Configured with: /build/gcc/src/gcc/configure --enable-languages=ada,c,c++,d,fortran,go,lto,m2,objc,obj-c++,rust,cobol --enable-bootstrap --prefix=/usr --libdir=/usr/lib --libexecdir=/usr/lib --mandir=/usr/share/man --infodir=/usr/share/info --with-bugurl=https://gitlab.archlinux.org/archlinux/packaging/packages/gcc/-/issues --with-build-config=bootstrap-lto --with-linker-hash-style=gnu --with-system-zlib --enable-__cxa_atexit --enable-cet=auto --enable-checking=release --enable-clocale=gnu --enable-default-pie --enable-default-ssp --enable-gnu-indirect-function --enable-gnu-unique-object --enable-libstdcxx-backtrace --enable-link-serialization=1 --enable-linker-build-id --enable-lto --enable-multilib --enable-plugin --enable-shared --enable-threads=posix --disable-libssp --disable-libstdcxx-pch --disable-werror
Thread model: posix
Supported LTO compression algorithms: zlib zstd
gcc version 15.2.1 20250813 (GCC) 
COLLECT_GCC_OPTIONS='-v' '-E' '-specs=/usr/local/musl/lib/musl-gcc.specs' '-mtune=generic' '-march=x86-64'
 /usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/cc1 -E -nostdinc -isystem /usr/local/musl/include -isystem /usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/include -quiet -v - -nostdinc -isystem /usr/local/musl/include -isystem /usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/include -mtune=generic -march=x86-64 -dumpbase -
ignoring duplicate directory "/usr/local/musl/include"
ignoring duplicate directory "/usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/include"
#include "..." search starts here:
#include <...> search starts here:
 /usr/local/musl/include
 /usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/include
End of search list.
# 0 "<stdin>"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "<stdin>"
COMPILER_PATH=/usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/:/usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/:/usr/lib/gcc/x86_64-pc-linux-gnu/:/usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/:/usr/lib/gcc/x86_64-pc-linux-gnu/
LIBRARY_PATH=/usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/:/usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/../../../../lib/:/lib/../lib/:/usr/lib/../lib/:/usr/lib/gcc/x86_64-pc-linux-gnu/15.2.1/../../../:/lib/:/usr/lib/
COLLECT_GCC_OPTIONS='-v' '-E' '-specs=/usr/local/musl/lib/musl-gcc.specs' '-mtune=generic' '-march=x86-64'
```
