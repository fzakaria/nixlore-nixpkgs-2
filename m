From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macemu/sheepshaver: "You don't have ANSI C header files."
Date: Wed, 17 Mar 2021 12:09:17 +0000
Message-ID: <116615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116615
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building macemu with @dustinlacewell 's following expression fails.
```
{ stdenv, fetchgit, autoconf, automake, file, gcc49, gtk2, libX11, perl,
  pkgconfig, SDL }:

stdenv.mkDerivation {
  name = "SheepShaver-2.3-git";

  src = fetchgit {
    url = https://github.com/cebix/macemu.git;
    rev = "5cbf07e9f537ddd224d7b7ed9922938701ea3daa";
    sha256 = "1b1rbchv95f0z47dfmm2w0cx52hh68alq1hp4c4cgwanjjakzg5r";
  };

  # Have to use gcc in order to avoid a known SheepShaver+SDL
  # segfault.
  buildInputs =
    [ autoconf automake file gcc49 gtk2 libX11 perl pkgconfig SDL ];

  preConfigure =
    ''
      substituteInPlace SheepShaver/src/Unix/configure.ac \
        --replace "/usr/bin/file" "${file}/bin/file"
      cd SheepShaver/src/Unix \
        && aclocal -I `aclocal --print-ac-dir` -I m4 \
        && autoheader \
        && autoconf
    '';

  configureFlags =
    [ "--enable-sdl-audio"
      "--enable-sdl-video" ];

  meta = with stdenv.lib; {
    homepage = http://sheepshaver.cebix.net/;
    description = "Open source PowerMac (classic MacOS) emulator";
    longDescription =
      ''
        A MacOS run-time environment and PowerPC emulator for BeOS and
        Linux that allows you to run classic MacOS applications inside
        the BeOS/Linux multitasking environment.  You need a copy of
        MacOS and a PowerMac ROM image to use SheepShaver.
      '';
    license = licenses.gpl2;
    maintainers = with maintainers; [ malyn ];
    platforms = platforms.linux;
  };
}
```
He reported that it built a while back, which leaves open the question "what changed"? It's rather odd that this ever built if the include ordering issue (explained later) was always present.
```
g++ -I../kpx_cpu/include -I../kpx_cpu/src -DUSE_JIT -I../include -I. -I../CrossPlatform -I../slirp -DHAVE_CONFIG_H -D_REENTRANT -DDATADIR=\"/nix/store/gwmi2jm6ahl7iwcny4ai7yfmwbmrrbki-SheepShaver-2.3-git/share/SheepShaver\" -g -O2 -I/nix/store/k0k9p6qxxqn6692xxdhysdddwqsnh5ll-SDL-1.2.15-dev/include/SDL -I/nix/store/k0k9p6qxxqn6692xxdhysdddwqsnh5ll-SDL-1.2.15-dev/include/SDL -I/nix/store/k0k9p6qxxqn6692xxdhysdddwqsnh5ll-SDL-1.2.15-dev/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT -I/nix/store/j2a5iqy6n8md3dxf0sfx7k1iywwmhgxv-gtk+-2.24.32-dev/include/gtk-2.0 -I/nix/store/d6fr184q5s35yzgaq9i8nvd9phb1m6sj-gtk+-2.24.32/lib/gtk-2.0/include -I/nix/store/lya3a14whsz9ki5iygssa6lm36pzngg0-glib-2.66.4-dev/include -I/nix/store/lya3a14whsz9ki5iygssa6lm36pzngg0-glib-2.66.4-dev/include/glib-2.0 -I/nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib/glib-2.0/include -I/nix/store/phcvgs86ysfy9frkmfybd1dy89zhyv7s-cairo-1.16.0-dev/include/cairo -I/nix/store/wga4rgg95bq5s440sd7gf1a85x32qda2-freetype-2.10.4-dev/include/freetype2 -I/nix/store/wga4rgg95bq5s440sd7gf1a85x32qda2-freetype-2.10.4-dev/include -I/nix/store/xqkq24q60n45qnhp59cgvw84ywdimbww-fontconfig-2.13.92-dev/include -I/nix/store/wga4rgg95bq5s440sd7gf1a85x32qda2-freetype-2.10.4-dev/include/freetype2 -I/nix/store/rc1iqylhhmf3d4wf1mcysak8n6asabmg-pango-1.47.0-dev/include/pango-1.0 -I/nix/store/6c2b95xlmp1nc72i2b6zqzdh4whakqy9-harfbuzz-2.7.2-dev/include/harfbuzz -I/nix/store/dj7x5gh3c39f2jaznsf2lypgl3mzixjz-gdk-pixbuf-2.42.2-dev/include/gdk-pixbuf-2.0 -I/nix/store/nvld6cbs0nc5qnkphf5nna4m9p9lxg46-atk-2.36.0-dev/include/atk-1.0 -c ../main.cpp -o obj/main.o
In file included from ../main.cpp:21:
./sysdeps.h:32:2: error: #error "You don't have ANSI C header files."
   32 | #error "You don't have ANSI C header files."
      |  ^~~~~
make: *** [Makefile:200: obj/main.o] Error 1
```
The reproducing command can be reduced to approximately (and probably further, but this is manageable):
```
g++ -I../kpx_cpu/include -I../kpx_cpu/src -DUSE_JIT -I../include -I. -I../CrossPlatform -I../slirp -DHAVE_CONFIG_H -D_REENTRANT -g -O2 -D_GNU_SOURCE=1 -D_REENTRANT -c ../main.cpp -o obj/main.o
```
Specifically, the error is raised from https://github.com/cebix/macemu/blob/5cbf07e9f537ddd224d7b7ed9922938701ea3daa/SheepShaver/src/Unix/sysdeps.h#L31 .

`sysdeps.h` is the first file included by `main.cpp` ( https://github.com/cebix/macemu/blob/5cbf07e9f537ddd224d7b7ed9922938701ea3daa/SheepShaver/src/main.cpp#L21 ). Note that the build command is run from the system specific Unix directory, thus this is how the common main.cpp file is tuned to individual platforms per the following: Some information about search order can be found at https://man7.org/linux/man-pages/man1/gcc.1.html under `Options for Directory Search`, however what we are looking for is listed in https://gcc.gnu.org/onlinedocs/cpp/Search-Path.html: `By default, the preprocessor looks for header files included by the quote form of the directive #include "file" first relative to the directory of the current file, and then in a preconfigured list of standard system directories.`. (PS: though.. `-I.` is also passed, so hm.)

Here is the failing check in `sysdeps.h`, with some surrounding lines:
```
#include "config.h"
#include "user_strings_unix.h"

#ifndef STDC_HEADERS
#error "You don't have ANSI C header files."
#endif

#ifdef HAVE_UNISTD_H
# include <sys/types.h>
# include <unistd.h>
#endif
```
We can check whether the value is, in fact, defined, with `gcc -E -dM`, and it is - which suggests that the issue is one of ordering.

The includes reported by `gcc -E -M` for the failing build command, yields the following:
```
In file included from ../main.cpp:21:
./sysdeps.h:32:2: error: #error "You don't have ANSI C header files."
   32 | #error "You don't have ANSI C header files."
      |  ^~~~~
main.o: ../main.cpp \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/stdc-predef.h \
 sysdeps.h config.h user_strings_unix.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/sys/types.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/features.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/sys/cdefs.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/wordsize.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/long-double.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/gnu/stubs.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/gnu/stubs-64.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/timesize.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/typesizes.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/time64.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/clock_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/clockid_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/time_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/timer_t.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include/stddef.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stdint-intn.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/endian.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/endian.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/endianness.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/byteswap.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/uintn-identity.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/sys/select.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/select.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/sigset_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/__sigset_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_timeval.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_timespec.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/select2.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/pthreadtypes.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/thread-shared-types.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/pthreadtypes-arch.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/struct_mutex.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/struct_rwlock.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/unistd.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/posix_opt.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/environments.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/confname.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/getopt_posix.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/getopt_core.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/unistd.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/unistd_ext.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/netinet/in.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stdint-uintn.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/sys/socket.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_iovec.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/socket.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/socket_type.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/sockaddr.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm/socket.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm-generic/socket.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/linux/posix_types.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/linux/stddef.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm/posix_types.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm/posix_types_64.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm-generic/posix_types.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm/bitsperlong.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm-generic/bitsperlong.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm/sockios.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/asm-generic/sockios.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_osockaddr.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/socket2.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/in.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/assert.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/stdio.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/libc-header-start.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include/stdarg.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/__fpos_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/__mbstate_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/__fpos64_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/__FILE.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/FILE.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_FILE.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/cookie_io_functions_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stdio_lim.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/floatn.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/floatn-common.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stdio.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stdio2.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/stdlib.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/cstdlib \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/x86_64-unknown-linux-gnu/bits/c++config.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/x86_64-unknown-linux-gnu/bits/os_defines.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/x86_64-unknown-linux-gnu/bits/cpu_defines.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/stdlib.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/waitflags.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/waitstatus.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/locale_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/__locale_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/alloca.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stdlib-bsearch.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stdlib-float.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stdlib.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/std_abs.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/string.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/strings.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/strings_fortified.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/string_fortified.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/signal.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/signum-generic.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/signum-arch.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/sig_atomic_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/siginfo_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/__sigval_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/siginfo-arch.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/siginfo-consts.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/siginfo-consts-arch.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/sigval_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/sigevent_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/sigevent-consts.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/sigaction.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/sigcontext.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/stack_t.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/sys/ucontext.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/sigstack.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/ss_flags.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_sigstack.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/sigthread.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/signal_ext.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/pthread.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/sched.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/sched.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_sched_param.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/cpu-set.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/time.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/time.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/timex.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_tm.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/types/struct_itimerspec.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/setjmp.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/fcntl.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/fcntl.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/fcntl-linux.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/linux/falloc.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/stat.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/fcntl2.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/sys/time.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/byteswap.h \
 ../include/main.h ../include/version.h ../include/prefs.h \
 ../include/prefs_editor.h ../include/cpu_emulation.h \
 ../kpx_cpu/src/cpu/vm.hpp ../include/emul_op.h ../include/xlowmem.h \
 ../include/xpram.h ../include/timer.h ../include/adb.h ../include/sony.h \
 ../include/disk.h ../include/cdrom.h ../include/scsi.h \
 ../include/video.h ../include/audio.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/vector \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_algobase.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/functexcept.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/exception_defines.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/cpp_type_traits.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/ext/type_traits.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/ext/numeric_traits.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_pair.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/move.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/type_traits \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_iterator_base_types.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_iterator_base_funcs.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/concept_check.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/debug/assertions.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_iterator.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/ptr_traits.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/debug/debug.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/predefined_ops.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/allocator.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/x86_64-unknown-linux-gnu/bits/c++allocator.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/ext/new_allocator.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/new \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/exception \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/exception.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/exception_ptr.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/cxxabi_init_exception.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/typeinfo \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/hash_bytes.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/nested_exception.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/memoryfwd.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_construct.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_uninitialized.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/ext/alloc_traits.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/alloc_traits.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_vector.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/initializer_list \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/stl_bvector.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/functional_hash.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/range_access.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/iterator_concepts.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/concepts \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/range_cmp.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/int_limits.h \
 /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/bits/vector.tcc \
 ../include/ether.h ../include/serial.h ../include/clip.h \
 ../include/extfs.h ../include/sys.h ../include/macos_util.h \
 ../include/cpu_emulation.h ../include/thunks.h ../include/rom_patches.h \
 ../include/user_strings.h ../CrossPlatform/vm_alloc.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/sys/mman.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/mman.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/mman-map-flags-generic.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/mman-linux.h \
 /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include/bits/mman-shared.h \
 ../CrossPlatform/sigsegv.h ../include/thunks.h ../include/debug.h
```
Some grepping shows that `/nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/include/c++/10.2.0/x86_64-unknown-linux-gnu/bits/c++config.h` is the _only_ file that defines STDC_HEADER, which raises the question of what in the world autoconf is doing at https://github.com/cebix/macemu/blob/5cbf07e9f537ddd224d7b7ed9922938701ea3daa/SheepShaver/src/Unix/configure.ac#L367 and https://github.com/autotools-mirror/autoconf/blob/v2.69/lib/autoconf/headers.m4#L726 , but I didn't look into it further.

In any case, we know the value is set. So further trying to track down the include ordering issue, we can look at gcc's flags and search paths by passing `-v`, and we know that nixos gcc is wrapped, so we can take a look at the wrapper with `nano $(which gcc)` and rediscover the `NIX_DEBUG=1` env var.

The first yields that the search paths are coming from the outside, and this NIX_DEBUG variable yields the following:
```
original flags to /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/bin/g++:
  -v
  -E
  -M
  -I../kpx_cpu/include
  -I../kpx_cpu/src
  -DUSE_JIT
  -I../include
  -I.
  -I../CrossPlatform
  -I../slirp
  -DHAVE_CONFIG_H
  -D_REENTRANT
  -DDATADIR=\"/nix/store/5n4bfi78nb069x42k9r1hqasaqinrj6s-SheepShaver-2.3-git/share/SheepShaver\"
  -g
  -O2
  -c
  ../main.cpp
extra flags after to /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/bin/g++:
  -B/nix/store/z5l2fm9byiz5yr82iznkv2rynr85ajnv-gcc-10.2.0-lib/lib
  -B/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/
  -idirafter
  /nix/store/f8ahd6cxx9ia4fzdiyczmhcv3c2qmd42-glibc-2.32-37-dev/include
  -idirafter
  /nix/store/sr0ci8f8pgby77fj4mpcl9bcgxji3676-gcc-10.2.0/lib/gcc/x86_64-unknown-linux-gnu/10.2.0/include-fixed
  -B/nix/store/ca37d3qrydh0wpw40kswsx30j8dyzxh2-gcc-wrapper-10.2.0/bin/
  -frandom-seed=9vz2m3vihw
  -frandom-seed=9js9zlc5wf
```
So after this partial lesson in tracking down preprocessor macros, I realized that define order depends on include order, and not the order that you pass the includes in (CITATION NEEDED?). So I don't understand how this ever worked, and though it leaves me uncomfortable, I ended up giving up on this thread for the moment.

My solution ended being to just pass `NIX_CFLAGS_COMPILE = "-DSTDC_HEADERS=1"` to the mkDerivation and it seems to compile fine...

So my question is:
The order includes are passed on the CLI doesnt influence the order they are evaluated, in this case, right??
Putting all the system includes before or after the local includes shouldn't matter because they're orthogonal right??
So how the heck did this ever work?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116615
