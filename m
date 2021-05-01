From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 8.0 -> 9.1
Date: Sat, 01 May 2021 17:30:29 +0000
Message-ID: <120549.c830666259@nixpkgs.nixlore.dev>
In-Reply-To: <120549@nixpkgs.nixlore.dev>
References: <120549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120549#issuecomment-830666259
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually everything except `libterminfo`, `libcurses`, `man`, `uudecode` and `libedit` builds on darwin.

libterminfo
```
these derivations will be built:
  /nix/store/0djmzr10nd9w1r1h8qxsg6sbvxf2dlyn-libterminfo-netbsd-9.1.drv
  /nix/store/30vhabsdv378ssbvfbqn92pgxpg24l6p-libcurses-netbsd-9.1.drv
  /nix/store/i41i4yzi1gyd10g6d135iwhsf2dkq0c2-libedit-netbsd-9.1.drv
building '/nix/store/0djmzr10nd9w1r1h8qxsg6sbvxf2dlyn-libterminfo-netbsd-9.1.drv'...
unpacking sources
unpacking source archive /nix/store/sma4y42q9nzrq4agxyl65afy8rdkjgfk-cvs-export
source root is cvs-export
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/k735pglj9cab8pgg6mgfhm966v5dsbwa-bash-4.4-p23/bin/bash -j 4 LOCALEDIR=/nix/store/hw6gs4zffsygrc6pnds5fd4yydxb9zab-libterminfo-netbsd-9.1/share/locale DOCDIR=/nix/store/hw6gs4zffsygrc6pnds5fd4yydxb9zab-libterminfo-netbsd-9.1/share/doc INFODIR=/nix/store/hw6gs4zffsygrc6pnds5fd4yydxb9zab-libterminfo-netbsd-9.1/share/info MANDIR=/nix/store/hw6gs4zffsygrc6pnds5fd4yydxb9zab-libterminfo-netbsd-9.1/share/man SHLIBDIR=/nix/store/hw6gs4zffsygrc6pnds5fd4yydxb9zab-libterminfo-netbsd-9.1/lib LIBDIR=/nix/store/hw6gs4zffsygrc6pnds5fd4yydxb9zab-libterminfo-netbsd-9.1/lib BINDIR=/nix/store/hw6gs4zffsygrc6pnds5fd4yydxb9zab-libterminfo-netbsd-9.1/bin STRIP=strip LD=ld CXX=clang++ CPP=cpp CC=clang AR=ar MACHINE_ARCH=x86_64 MACHINE=amd64 TOOL_STAT=/nix/store/968715d7s8aanv9ap93gbh78hdl0a0fr-stat-netbsd-9.1/bin/stat
--- terminfo.html3 ---
--- termcap.html3 ---
--- hash.c ---
--- termcap_hash.c ---
--- terminfo.html3 ---
#    format  libterminfo/terminfo.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  terminfo.3 > terminfo.html3.tmp &&  mv -f terminfo.html3.tmp terminfo.html3;  else  groff -Tlatin1 -mdoc2html terminfo.3   > terminfo.html3.tmp && mv -f terminfo.html3.tmp terminfo.html3;  fi
--- termcap.html3 ---
#    format  libterminfo/termcap.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  termcap.3 > termcap.html3.tmp &&  mv -f termcap.html3.tmp termcap.html3;  else  groff -Tlatin1 -mdoc2html termcap.3   > termcap.html3.tmp && mv -f termcap.html3.tmp termcap.html3;  fi
--- hash.c ---
Generating terminfo hash
NETBSDSRCDIR=/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export  TOOL_AWK=awk  TOOL_NBPERF=nbperf  TOOL_SED=sed  TOOL_SORT=  TOOL_TIC=tic /nix/store/k735pglj9cab8pgg6mgfhm966v5dsbwa-bash-4.4-p23/bin/bash genhash term.h > hash.c
--- termcap_hash.c ---
Generating termcap hash
NETBSDSRCDIR=/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export  TOOL_AWK=awk  TOOL_NBPERF=nbperf  TOOL_SED=sed  TOOL_SORT=  TOOL_TIC=tic /nix/store/k735pglj9cab8pgg6mgfhm966v5dsbwa-bash-4.4-p23/bin/bash genthash termcap_map.c > termcap_hash.c
--- compiled_terms.c ---
--- terminfo.5 ---
--- compiled_terms.c ---
Generating compiled terminfo descriptions
NETBSDSRCDIR=/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export  TOOL_AWK=awk  TOOL_NBPERF=nbperf  TOOL_SED=sed  TOOL_SORT=  TOOL_TIC=tic /nix/store/k735pglj9cab8pgg6mgfhm966v5dsbwa-bash-4.4-p23/bin/bash genterms term.h /private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/share/terminfo/terminfo > compiled_terms.c
--- terminfo.5 ---
Generating terminfo man pages
NETBSDSRCDIR=/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export  TOOL_AWK=awk  TOOL_NBPERF=nbperf  TOOL_SED=sed  TOOL_SORT=  TOOL_TIC=tic /nix/store/k735pglj9cab8pgg6mgfhm966v5dsbwa-bash-4.4-p23/bin/bash genman terminfo.5.in term.h termcap_map.c > terminfo.5
--- termcap_hash.c ---
.....
..
--- hash.c ---
.
--- term.o ---
--- ti.o ---
--- setupterm.o ---
--- term.o ---
#   compile  libterminfo/term.o
clang -O2  -std=gnu99     -Wno-sign-compare -Wno-pointer-sign  -Wall -Wstrict-prototypes -Wmissing-prototypes -Wpointer-arith -Wno-sign-compare   -Wreturn-type -Wswitch -Wshadow -Wcast-qual -Wwrite-strings -Wextra -Wno-unused-parameter -Wno-sign-compare -Wold-style-definition -Wsign-compare -Wformat=2   -Wpointer-sign -Wmissing-noreturn     -fPIE    -I/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo -I/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo  -c    term.c -o term.o
--- ti.o ---
#   compile  libterminfo/ti.o
clang -O2  -std=gnu99     -Wno-sign-compare -Wno-pointer-sign  -Wall -Wstrict-prototypes -Wmissing-prototypes -Wpointer-arith -Wno-sign-compare   -Wreturn-type -Wswitch -Wshadow -Wcast-qual -Wwrite-strings -Wextra -Wno-unused-parameter -Wno-sign-compare -Wold-style-definition -Wsign-compare -Wformat=2   -Wpointer-sign -Wmissing-noreturn     -fPIE    -I/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo -I/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo  -c    ti.c -o ti.o
--- setupterm.o ---
#   compile  libterminfo/setupterm.o
clang -O2  -std=gnu99     -Wno-sign-compare -Wno-pointer-sign  -Wall -Wstrict-prototypes -Wmissing-prototypes -Wpointer-arith -Wno-sign-compare   -Wreturn-type -Wswitch -Wshadow -Wcast-qual -Wwrite-strings -Wextra -Wno-unused-parameter -Wno-sign-compare -Wold-style-definition -Wsign-compare -Wformat=2   -Wpointer-sign -Wmissing-noreturn     -fPIE    -I/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo -I/private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo  -c    setupterm.c -o setupterm.o
objcopy -x  setupterm.o
sh: line 7: objcopy: command not found
--- ti.o ---
objcopy -x  ti.o
--- setupterm.o ---
*** [setupterm.o] Error code 127

make: stopped in /private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo
--- ti.o ---
sh: line 7: objcopy: command not found
*** [ti.o] Error code 127

make: stopped in /private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo
--- term.o ---
objcopy -x  term.o
sh: line 7: objcopy: command not found
*** [term.o] Error code 127

make: stopped in /private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo
3 errors

make: stopped in /private/tmp/nix-build-libterminfo-netbsd-9.1.drv-0/cvs-export/lib/libterminfo
builder for '/nix/store/0djmzr10nd9w1r1h8qxsg6sbvxf2dlyn-libterminfo-netbsd-9.1.drv' failed with exit code 2
cannot build derivation '/nix/store/i41i4yzi1gyd10g6d135iwhsf2dkq0c2-libedit-netbsd-9.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/i41i4yzi1gyd10g6d135iwhsf2dkq0c2-libedit-netbsd-9.1.drv' failed
```
uudecode
```
these derivations will be built:
  /nix/store/jvdhi12dd7ykwr4jzv3hqzs1gcmqx482-uudecode-netbsd-9.1.drv
building '/nix/store/jvdhi12dd7ykwr4jzv3hqzs1gcmqx482-uudecode-netbsd-9.1.drv'...
unpacking sources
unpacking source archive /nix/store/lq4as8bcrva3yi0x6rvs1bhhqsr2as33-cvs-export
source root is cvs-export
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/k735pglj9cab8pgg6mgfhm966v5dsbwa-bash-4.4-p23/bin/bash -j 4 LOCALEDIR=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/share/locale DOCDIR=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/share/doc INFODIR=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/share/info MANDIR=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/share/man SHLIBDIR=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/lib LIBDIR=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/lib BINDIR=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/bin STRIP=strip LD=ld CXX=clang++ CPP=cpp CC=clang AR=ar MACHINE_ARCH=x86_64 MACHINE=amd64 TOOL_STAT=/nix/store/968715d7s8aanv9ap93gbh78hdl0a0fr-stat-netbsd-9.1/bin/stat
--- .gdbinit ---
--- uudecode.o ---
--- .gdbinit ---
rm -f .gdbinit
--- uudecode.o ---
#   compile  uudecode/uudecode.o
clang -O2   -fPIE   -std=gnu99          -c    uudecode.c
--- .gdbinit ---
touch .gdbinit
--- uudecode ---
#      link  uudecode/uudecode
clang      -pie      -o uudecode  uudecode.o  -Wl,-rpath,/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/lib  -L=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/lib     
clang-7: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
ld: warning: directory not found for option '-L=/nix/store/d2i56pigj4b7iq0wwxwrgjphd6k67irb-uudecode-netbsd-9.1/lib'
Undefined symbols for architecture x86_64:
  "_res_9_b64_pton", referenced from:
      _decode in uudecode.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
*** [uudecode] Error code 1

make: stopped in /private/tmp/nix-build-uudecode-netbsd-9.1.drv-0/cvs-export/usr.bin/uudecode
1 error

make: stopped in /private/tmp/nix-build-uudecode-netbsd-9.1.drv-0/cvs-export/usr.bin/uudecode
builder for '/nix/store/jvdhi12dd7ykwr4jzv3hqzs1gcmqx482-uudecode-netbsd-9.1.drv' failed with exit code 2
error: build of '/nix/store/jvdhi12dd7ykwr4jzv3hqzs1gcmqx482-uudecode-netbsd-9.1.drv
```
man
```
these derivations will be built:
  /nix/store/znwcrn9kiv520p6bq42irj8j433ka2q9-man-netbsd-9.1.drv
building '/nix/store/znwcrn9kiv520p6bq42irj8j433ka2q9-man-netbsd-9.1.drv'...
unpacking sources
unpacking source archive /nix/store/jwi34wqzfvl2f0xqrpwx5bqhpmlx9401-cvs-export
source root is cvs-export
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/k735pglj9cab8pgg6mgfhm966v5dsbwa-bash-4.4-p23/bin/bash -j 4 LOCALEDIR=/nix/store/cwza07zp737kdxqwxqiq1l3vsis1ych1-man-netbsd-9.1/share/locale DOCDIR=/nix/store/cwza07zp737kdxqwxqiq1l3vsis1ych1-man-netbsd-9.1/share/doc INFODIR=/nix/store/cwza07zp737kdxqwxqiq1l3vsis1ych1-man-netbsd-9.1/share/info MANDIR=/nix/store/cwza07zp737kdxqwxqiq1l3vsis1ych1-man-netbsd-9.1/share/man SHLIBDIR=/nix/store/cwza07zp737kdxqwxqiq1l3vsis1ych1-man-netbsd-9.1/lib LIBDIR=/nix/store/cwza07zp737kdxqwxqiq1l3vsis1ych1-man-netbsd-9.1/lib BINDIR=/nix/store/cwza07zp737kdxqwxqiq1l3vsis1ych1-man-netbsd-9.1/bin STRIP= LD= CXX= CPP= CC= AR= MACHINE_ARCH=x86_64 MACHINE=amd64 FILESDIR=\$\(out\)/share TOOL_STAT=/nix/store/968715d7s8aanv9ap93gbh78hdl0a0fr-stat-netbsd-9.1/bin/stat
--- all-man0 ---
--- all-man1 ---
--- all-man2 ---
--- all-man3 ---
--- all-man0 ---
all ===> man0
--- all-man1 ---
all ===> man1
--- all-man2 ---
all ===> man2
--- all-man3 ---
all ===> man3
--- all-man1 ---
--- cd.html1 ---
--- all-man2 ---
--- siginfo.html2 ---
--- all-man0 ---
--- man ---
--- all-man1 ---
#    format  man1/cd.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cd.1 > cd.html1.tmp &&  mv -f cd.html1.tmp cd.html1;  else  groff -Tlatin1 -mdoc2html cd.1   > cd.html1.tmp && mv -f cd.html1.tmp cd.html1;  fi
--- all-man2 ---
#    format  man2/siginfo.html2
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  siginfo.2 > siginfo.html2.tmp &&  mv -f siginfo.html2.tmp siginfo.html2;  else  groff -Tlatin1 -mdoc2html siginfo.2   > siginfo.html2.tmp && mv -f siginfo.html2.tmp siginfo.html2;  fi
--- all-man0 ---
/nix/store/k735pglj9cab8pgg6mgfhm966v5dsbwa-bash-4.4-p23/bin/bash mkman
Preparing data ...
--- all-man1 ---
--- intro.html1 ---
--- all-man2 ---
--- ucontext.html2 ---
--- all-man1 ---
#    format  man1/intro.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  intro.1 > intro.html1.tmp &&  mv -f intro.html1.tmp intro.html1;  else  groff -Tlatin1 -mdoc2html intro.1   > intro.html1.tmp && mv -f intro.html1.tmp intro.html1;  fi
--- all-man2 ---
#    format  man2/ucontext.html2
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ucontext.2 > ucontext.html2.tmp &&  mv -f ucontext.html2.tmp ucontext.html2;  else  groff -Tlatin1 -mdoc2html ucontext.2   > ucontext.html2.tmp && mv -f ucontext.html2.tmp ucontext.html2;  fi
--- all-man0 ---
xargs: file: No such file or directory
Creating man1
Creating man2
--- all-man1 ---
--- wait.html1 ---
#    format  man1/wait.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  wait.1 > wait.html1.tmp &&  mv -f wait.html1.tmp wait.html1;  else  groff -Tlatin1 -mdoc2html wait.1   > wait.html1.tmp && mv -f wait.html1.tmp wait.html1;  fi
--- all-man3lua ---
--- all-man0 ---
Creating man3
--- all-man3lua ---
all ===> man3lua
--- all-man3 ---
--- _DIAGASSERT.html3 ---
--- all-man0 ---
Creating man4
--- all-man3 ---
#    format  man3/_DIAGASSERT.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  _DIAGASSERT.3 > _DIAGASSERT.html3.tmp &&  mv -f _DIAGASSERT.html3.tmp _DIAGASSERT.html3;  else  groff -Tlatin1 -mdoc2html _DIAGASSERT.3   > _DIAGASSERT.html3.tmp && mv -f _DIAGASSERT.html3.tmp _DIAGASSERT.html3;  fi
--- all-man1 ---
--- ld.so.html1 ---
--- all-man0 ---
Creating man5
--- all-man1 ---
#    format  man1/ld.so.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ld.so.1 > ld.so.html1.tmp &&  mv -f ld.so.html1.tmp ld.so.html1;  else  groff -Tlatin1 -mdoc2html ld.so.1   > ld.so.html1.tmp && mv -f ld.so.html1.tmp ld.so.html1;  fi
--- all-man3lua ---
--- bozohttpd.html3lua ---
#    format  man3lua/bozohttpd.html3lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bozohttpd.3lua > bozohttpd.html3lua.tmp &&  mv -f bozohttpd.html3lua.tmp bozohttpd.html3lua;  else  groff -Tlatin1 -mdoc2html bozohttpd.3lua   > bozohttpd.html3lua.tmp && mv -f bozohttpd.html3lua.tmp bozohttpd.html3lua;  fi
--- all-man0 ---
Creating man6
--- all-man3 ---
--- __CONCAT.html3 ---
#    format  man3/__CONCAT.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __CONCAT.3 > __CONCAT.html3.tmp &&  mv -f __CONCAT.html3.tmp __CONCAT.html3;  else  groff -Tlatin1 -mdoc2html __CONCAT.3   > __CONCAT.html3.tmp && mv -f __CONCAT.html3.tmp __CONCAT.html3;  fi
--- all-man1 ---
--- all-man1.atari ---
--- all-man3lua ---
--- gpio.html3lua ---
--- all-man0 ---
Creating man7
--- all-man1 ---
all ===> man1/man1.atari
--- all-man3lua ---
#    format  man3lua/gpio.html3lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpio.3lua > gpio.html3lua.tmp &&  mv -f gpio.html3lua.tmp gpio.html3lua;  else  groff -Tlatin1 -mdoc2html gpio.3lua   > gpio.html3lua.tmp && mv -f gpio.html3lua.tmp gpio.html3lua;  fi
--- all-man3 ---
--- __UNCONST.html3 ---
#    format  man3/__UNCONST.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __UNCONST.3 > __UNCONST.html3.tmp &&  mv -f __UNCONST.html3.tmp __UNCONST.html3;  else  groff -Tlatin1 -mdoc2html __UNCONST.3   > __UNCONST.html3.tmp && mv -f __UNCONST.html3.tmp __UNCONST.html3;  fi
--- all-man0 ---
Creating man8
--- all-man3lua ---
--- intro.html3lua ---
--- all-man1 ---
--- edahdi.html1 ---
--- all-man3lua ---
#    format  man3lua/intro.html3lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  intro.3lua > intro.html3lua.tmp &&  mv -f intro.html3lua.tmp intro.html3lua;  else  groff -Tlatin1 -mdoc2html intro.3lua   > intro.html3lua.tmp && mv -f intro.html3lua.tmp intro.html3lua;  fi
--- all-man1 ---
#    format  man1.atari/edahdi.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  edahdi.1 > edahdi.html1.tmp &&  mv -f edahdi.html1.tmp edahdi.html1;  else  groff -Tlatin1 -mdoc2html edahdi.1   > edahdi.html1.tmp && mv -f edahdi.html1.tmp edahdi.html1;  fi
--- all-man0 ---
Creating man9
--- all-man3 ---
--- __USE.html3 ---
#    format  man3/__USE.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __USE.3 > __USE.html3.tmp &&  mv -f __USE.html3.tmp __USE.html3;  else  groff -Tlatin1 -mdoc2html __USE.3   > __USE.html3.tmp && mv -f __USE.html3.tmp __USE.html3;  fi
--- all-man3lua ---
--- netpgp.html3lua ---
--- all-man1 ---
--- msconfig.html1 ---
--- all-man3lua ---
#    format  man3lua/netpgp.html3lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  netpgp.3lua > netpgp.html3lua.tmp &&  mv -f netpgp.html3lua.tmp netpgp.html3lua;  else  groff -Tlatin1 -mdoc2html netpgp.3lua   > netpgp.html3lua.tmp && mv -f netpgp.html3lua.tmp netpgp.html3lua;  fi
--- all-man1 ---
#    format  man1.atari/msconfig.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  msconfig.1 > msconfig.html1.tmp &&  mv -f msconfig.html1.tmp msconfig.html1;  else  groff -Tlatin1 -mdoc2html msconfig.1   > msconfig.html1.tmp && mv -f msconfig.html1.tmp msconfig.html1;  fi
--- all-man3 ---
--- CMSG_DATA.html3 ---
#    format  man3/CMSG_DATA.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  CMSG_DATA.3 > CMSG_DATA.html3.tmp &&  mv -f CMSG_DATA.html3.tmp CMSG_DATA.html3;  else  groff -Tlatin1 -mdoc2html CMSG_DATA.3   > CMSG_DATA.html3.tmp && mv -f CMSG_DATA.html3.tmp CMSG_DATA.html3;  fi
--- all-man0 ---
--- man.ps ---
for i in 1 2 3 4 5 6 7 8 9 ;                                     do                                                      for f in `grep "${i}\$" intros` `cat man${i}` ;  do                                             if [ ! -f ${f} ]; then                  continue ;                      fi ;                                    if grep -q ^\\.TS back ;                then                                    echo >&2 ${f} ;                         cat ${f} | tbl | troff -msafer -man -Tps ;  else                                        echo >&2 ${f} "(tbl)" ;         cat ${f} | troff -msafer -man -Tps ;  fi ;                                      done >man${i}pages.tmp ;                        cat man${i}pages.tmp                            | grep -v '^x stop'                             | grops >man${i}pages.ps ;                      rm man${i}pages.tmp ;           done
--- all-man3lua ---
--- sqlite.html3lua ---
#    format  man3lua/sqlite.html3lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  sqlite.3lua > sqlite.html3lua.tmp &&  mv -f sqlite.html3lua.tmp sqlite.html3lua;  else  groff -Tlatin1 -mdoc2html sqlite.3lua   > sqlite.html3lua.tmp && mv -f sqlite.html3lua.tmp sqlite.html3lua;  fi
--- all-man1 ---
--- all-man1.x68k ---
all ===> man1/man1.x68k
--- all-man3 ---
--- __alignof__.html3 ---
#    format  man3/__alignof__.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __alignof__.3 > __alignof__.html3.tmp &&  mv -f __alignof__.html3.tmp __alignof__.html3;  else  groff -Tlatin1 -mdoc2html __alignof__.3   > __alignof__.html3.tmp && mv -f __alignof__.html3.tmp __alignof__.html3;  fi
--- all-man0 ---
../man1/intro.1
--- all-man3lua ---
--- syslog.html3lua ---
--- all-man1 ---
--- aout2hux.html1 ---
--- all-man3lua ---
#    format  man3lua/syslog.html3lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  syslog.3lua > syslog.html3lua.tmp &&  mv -f syslog.html3lua.tmp syslog.html3lua;  else  groff -Tlatin1 -mdoc2html syslog.3lua   > syslog.html3lua.tmp && mv -f syslog.html3lua.tmp syslog.html3lua;  fi
--- all-man3 ---
--- __arraycount.html3 ---
--- all-man1 ---
#    format  man1.x68k/aout2hux.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  aout2hux.1 > aout2hux.html1.tmp &&  mv -f aout2hux.html1.tmp aout2hux.html1;  else  groff -Tlatin1 -mdoc2html aout2hux.1   > aout2hux.html1.tmp && mv -f aout2hux.html1.tmp aout2hux.html1;  fi
--- all-man3 ---
#    format  man3/__arraycount.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __arraycount.3 > __arraycount.html3.tmp &&  mv -f __arraycount.html3.tmp __arraycount.html3;  else  groff -Tlatin1 -mdoc2html __arraycount.3   > __arraycount.html3.tmp && mv -f __arraycount.html3.tmp __arraycount.html3;  fi
--- all-man4 ---
--- all-man1 ---
--- bellctrl.html1 ---
--- all-man3 ---
--- __builtin_constant_p.html3 ---
--- all-man1 ---
#    format  man1.x68k/bellctrl.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  bellctrl.1 > bellctrl.html1.tmp &&  mv -f bellctrl.html1.tmp bellctrl.html1;  else  groff -Tlatin1 -mdoc2html bellctrl.1   > bellctrl.html1.tmp && mv -f bellctrl.html1.tmp bellctrl.html1;  fi
--- all-man3 ---
#    format  man3/__builtin_constant_p.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __builtin_constant_p.3 > __builtin_constant_p.html3.tmp &&  mv -f __builtin_constant_p.html3.tmp __builtin_constant_p.html3;  else  groff -Tlatin1 -mdoc2html __builtin_constant_p.3   > __builtin_constant_p.html3.tmp && mv -f __builtin_constant_p.html3.tmp __builtin_constant_p.html3;  fi
--- all-man4 ---
all ===> man4
--- all-man1 ---
--- loadfont.html1 ---
--- all-man3 ---
--- __builtin_prefetch.html3 ---
#    format  man3/__builtin_prefetch.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __builtin_prefetch.3 > __builtin_prefetch.html3.tmp &&  mv -f __builtin_prefetch.html3.tmp __builtin_prefetch.html3;  else  groff -Tlatin1 -mdoc2html __builtin_prefetch.3   > __builtin_prefetch.html3.tmp && mv -f __builtin_prefetch.html3.tmp __builtin_prefetch.html3;  fi
--- all-man1 ---
#    format  man1.x68k/loadfont.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  loadfont.1 > loadfont.html1.tmp &&  mv -f loadfont.html1.tmp loadfont.html1;  else  groff -Tlatin1 -mdoc2html loadfont.1   > loadfont.html1.tmp && mv -f loadfont.html1.tmp loadfont.html1;  fi
--- all-man3 ---
--- __builtin_return_address.html3 ---
--- all-man1 ---
--- loadkmap.html1 ---
--- all-man3 ---
#    format  man3/__builtin_return_address.html3
--- all-man1 ---
#    format  man1.x68k/loadkmap.html1
--- all-man3 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __builtin_return_address.3 > __builtin_return_address.html3.tmp &&  mv -f __builtin_return_address.html3.tmp __builtin_return_address.html3;  else  groff -Tlatin1 -mdoc2html __builtin_return_address.3   > __builtin_return_address.html3.tmp && mv -f __builtin_return_address.html3.tmp __builtin_return_address.html3;  fi
--- all-man1 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  loadkmap.1 > loadkmap.html1.tmp &&  mv -f loadkmap.html1.tmp loadkmap.html1;  else  groff -Tlatin1 -mdoc2html loadkmap.1   > loadkmap.html1.tmp && mv -f loadkmap.html1.tmp loadkmap.html1;  fi
--- palette.html1 ---
--- all-man3 ---
--- __builtin_types_compatible_p.html3 ---
#    format  man3/__builtin_types_compatible_p.html3
--- all-man1 ---
#    format  man1.x68k/palette.html1
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  palette.1 > palette.html1.tmp &&  mv -f palette.html1.tmp palette.html1;  else  groff -Tlatin1 -mdoc2html palette.1   > palette.html1.tmp && mv -f palette.html1.tmp palette.html1;  fi
--- all-man3 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __builtin_types_compatible_p.3 > __builtin_types_compatible_p.html3.tmp &&  mv -f __builtin_types_compatible_p.html3.tmp __builtin_types_compatible_p.html3;  else  groff -Tlatin1 -mdoc2html __builtin_types_compatible_p.3   > __builtin_types_compatible_p.html3.tmp && mv -f __builtin_types_compatible_p.html3.tmp __builtin_types_compatible_p.html3;  fi
--- __insn_barrier.html3 ---
--- all-man1 ---
--- tvctrl.html1 ---
--- all-man3 ---
#    format  man3/__insn_barrier.html3
--- all-man1 ---
#    format  man1.x68k/tvctrl.html1
--- all-man3 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  __insn_barrier.3 > __insn_barrier.html3.tmp &&  mv -f __insn_barrier.html3.tmp __insn_barrier.html3;  else  groff -Tlatin1 -mdoc2html __insn_barrier.3   > __insn_barrier.html3.tmp && mv -f __insn_barrier.html3.tmp __insn_barrier.html3;  fi
--- all-man1 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  tvctrl.1 > tvctrl.html1.tmp &&  mv -f tvctrl.html1.tmp tvctrl.html1;  else  groff -Tlatin1 -mdoc2html tvctrl.1   > tvctrl.html1.tmp && mv -f tvctrl.html1.tmp tvctrl.html1;  fi
--- all-man3 ---
--- assert.html3 ---
--- all-man5 ---
--- all-man3 ---
#    format  man3/assert.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  assert.3 > assert.html3.tmp &&  mv -f assert.html3.tmp assert.html3;  else  groff -Tlatin1 -mdoc2html assert.3   > assert.html3.tmp && mv -f assert.html3.tmp assert.html3;  fi
--- all-man5 ---
all ===> man5
--- all-man3 ---
--- attribute.html3 ---
#    format  man3/attribute.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  attribute.3 > attribute.html3.tmp &&  mv -f attribute.html3.tmp attribute.html3;  else  groff -Tlatin1 -mdoc2html attribute.3   > attribute.html3.tmp && mv -f attribute.html3.tmp attribute.html3;  fi
--- all-man0 ---
grops:<standard input> (<standard input>):506: warning: no final 'x stop' command
--- all-man5 ---
--- a.out.html5 ---
#    format  man5/a.out.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  a.out.5 > a.out.html5.tmp &&  mv -f a.out.html5.tmp a.out.html5;  else  groff -Tlatin1 -mdoc2html a.out.5   > a.out.html5.tmp && mv -f a.out.html5.tmp a.out.html5;  fi
--- all-man3 ---
--- bitmap.html3 ---
#    format  man3/bitmap.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bitmap.3 > bitmap.html3.tmp &&  mv -f bitmap.html3.tmp bitmap.html3;  else  groff -Tlatin1 -mdoc2html bitmap.3   > bitmap.html3.tmp && mv -f bitmap.html3.tmp bitmap.html3;  fi
--- all-man5 ---
--- acct.html5 ---
--- all-man3 ---
--- bitops.html3 ---
--- all-man5 ---
#    format  man5/acct.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  acct.5 > acct.html5.tmp &&  mv -f acct.html5.tmp acct.html5;  else  groff -Tlatin1 -mdoc2html acct.5   > acct.html5.tmp && mv -f acct.html5.tmp acct.html5;  fi
--- all-man3 ---
#    format  man3/bitops.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bitops.3 > bitops.html3.tmp &&  mv -f bitops.html3.tmp bitops.html3;  else  groff -Tlatin1 -mdoc2html bitops.3   > bitops.html3.tmp && mv -f bitops.html3.tmp bitops.html3;  fi
--- all-man5 ---
--- ar.html5 ---
--- all-man0 ---
../man3/intro.3
--- all-man3 ---
--- bits.html3 ---
--- all-man5 ---
#    format  man5/ar.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ar.5 > ar.html5.tmp &&  mv -f ar.html5.tmp ar.html5;  else  groff -Tlatin1 -mdoc2html ar.5   > ar.html5.tmp && mv -f ar.html5.tmp ar.html5;  fi
--- all-man3 ---
#    format  man3/bits.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bits.3 > bits.html3.tmp &&  mv -f bits.html3.tmp bits.html3;  else  groff -Tlatin1 -mdoc2html bits.3   > bits.html3.tmp && mv -f bits.html3.tmp bits.html3;  fi
--- all-man5 ---
--- autofs.html5 ---
--- all-man3 ---
--- bitstring.html3 ---
--- all-man5 ---
#    format  man5/autofs.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  autofs.5 > autofs.html5.tmp &&  mv -f autofs.html5.tmp autofs.html5;  else  groff -Tlatin1 -mdoc2html autofs.5   > autofs.html5.tmp && mv -f autofs.html5.tmp autofs.html5;  fi
--- all-man3 ---
#    format  man3/bitstring.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bitstring.3 > bitstring.html3.tmp &&  mv -f bitstring.html3.tmp bitstring.html3;  else  groff -Tlatin1 -mdoc2html bitstring.3   > bitstring.html3.tmp && mv -f bitstring.html3.tmp bitstring.html3;  fi
--- all-man4 ---
--- aac.html4 ---
#    format  man4/aac.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  aac.4 > aac.html4.tmp &&  mv -f aac.html4.tmp aac.html4;  else  groff -Tlatin1 -mdoc2html aac.4   > aac.html4.tmp && mv -f aac.html4.tmp aac.html4;  fi
--- all-man3 ---
--- cdefs.html3 ---
--- all-man5 ---
--- boot.cfg.html5 ---
--- all-man3 ---
#    format  man3/cdefs.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cdefs.3 > cdefs.html3.tmp &&  mv -f cdefs.html3.tmp cdefs.html3;  else  groff -Tlatin1 -mdoc2html cdefs.3   > cdefs.html3.tmp && mv -f cdefs.html3.tmp cdefs.html3;  fi
--- all-man5 ---
#    format  man5/boot.cfg.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  boot.cfg.5 > boot.cfg.html5.tmp &&  mv -f boot.cfg.html5.tmp boot.cfg.html5;  else  groff -Tlatin1 -mdoc2html boot.cfg.5   > boot.cfg.html5.tmp && mv -f boot.cfg.html5.tmp boot.cfg.html5;  fi
--- all-man4 ---
--- ac97.html4 ---
#    format  man4/ac97.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ac97.4 > ac97.html4.tmp &&  mv -f ac97.html4.tmp ac97.html4;  else  groff -Tlatin1 -mdoc2html ac97.4   > ac97.html4.tmp && mv -f ac97.html4.tmp ac97.html4;  fi
--- all-man3 ---
--- dirent.html3 ---
--- all-man5 ---
--- capfile.html5 ---
--- all-man3 ---
#    format  man3/dirent.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dirent.3 > dirent.html3.tmp &&  mv -f dirent.html3.tmp dirent.html3;  else  groff -Tlatin1 -mdoc2html dirent.3   > dirent.html3.tmp && mv -f dirent.html3.tmp dirent.html3;  fi
--- all-man5 ---
#    format  man5/capfile.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  capfile.5 > capfile.html5.tmp &&  mv -f capfile.html5.tmp capfile.html5;  else  groff -Tlatin1 -mdoc2html capfile.5   > capfile.html5.tmp && mv -f capfile.html5.tmp capfile.html5;  fi
--- all-man4 ---
--- acardide.html4 ---
#    format  man4/acardide.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  acardide.4 > acardide.html4.tmp &&  mv -f acardide.html4.tmp acardide.html4;  else  groff -Tlatin1 -mdoc2html acardide.4   > acardide.html4.tmp && mv -f acardide.html4.tmp acardide.html4;  fi
--- all-man3 ---
--- dlfcn.html3 ---
--- all-man5 ---
--- core.html5 ---
--- all-man3 ---
#    format  man3/dlfcn.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dlfcn.3 > dlfcn.html3.tmp &&  mv -f dlfcn.html3.tmp dlfcn.html3;  else  groff -Tlatin1 -mdoc2html dlfcn.3   > dlfcn.html3.tmp && mv -f dlfcn.html3.tmp dlfcn.html3;  fi
--- all-man5 ---
#    format  man5/core.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  core.5 > core.html5.tmp &&  mv -f core.html5.tmp core.html5;  else  groff -Tlatin1 -mdoc2html core.5   > core.html5.tmp && mv -f core.html5.tmp core.html5;  fi
--- all-man4 ---
--- aceride.html4 ---
#    format  man4/aceride.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  aceride.4 > aceride.html4.tmp &&  mv -f aceride.html4.tmp aceride.html4;  else  groff -Tlatin1 -mdoc2html aceride.4   > aceride.html4.tmp && mv -f aceride.html4.tmp aceride.html4;  fi
--- all-man3 ---
--- dl_iterate_phdr.html3 ---
--- all-man5 ---
--- daily.html5 ---
--- all-man3 ---
#    format  man3/dl_iterate_phdr.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dl_iterate_phdr.3 > dl_iterate_phdr.html3.tmp &&  mv -f dl_iterate_phdr.html3.tmp dl_iterate_phdr.html3;  else  groff -Tlatin1 -mdoc2html dl_iterate_phdr.3   > dl_iterate_phdr.html3.tmp && mv -f dl_iterate_phdr.html3.tmp dl_iterate_phdr.html3;  fi
--- all-man5 ---
#    format  man5/daily.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  daily.5 > daily.html5.tmp &&  mv -f daily.html5.tmp daily.html5;  else  groff -Tlatin1 -mdoc2html daily.5   > daily.html5.tmp && mv -f daily.html5.tmp daily.html5;  fi
--- all-man4 ---
--- acphy.html4 ---
#    format  man4/acphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  acphy.4 > acphy.html4.tmp &&  mv -f acphy.html4.tmp acphy.html4;  else  groff -Tlatin1 -mdoc2html acphy.4   > acphy.html4.tmp && mv -f acphy.html4.tmp acphy.html4;  fi
--- all-man3 ---
--- end.html3 ---
--- all-man5 ---
--- disktab.html5 ---
--- all-man3 ---
#    format  man3/end.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  end.3 > end.html3.tmp &&  mv -f end.html3.tmp end.html3;  else  groff -Tlatin1 -mdoc2html end.3   > end.html3.tmp && mv -f end.html3.tmp end.html3;  fi
--- all-man5 ---
#    format  man5/disktab.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  disktab.5 > disktab.html5.tmp &&  mv -f disktab.html5.tmp disktab.html5;  else  groff -Tlatin1 -mdoc2html disktab.5   > disktab.html5.tmp && mv -f disktab.html5.tmp disktab.html5;  fi
--- all-man4 ---
--- adbbt.html4 ---
#    format  man4/adbbt.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  adbbt.4 > adbbt.html4.tmp &&  mv -f adbbt.html4.tmp adbbt.html4;  else  groff -Tlatin1 -mdoc2html adbbt.4   > adbbt.html4.tmp && mv -f adbbt.html4.tmp adbbt.html4;  fi
--- all-man3 ---
--- fast_divide32.html3 ---
#    format  man3/fast_divide32.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fast_divide32.3 > fast_divide32.html3.tmp &&  mv -f fast_divide32.html3.tmp fast_divide32.html3;  else  groff -Tlatin1 -mdoc2html fast_divide32.3   > fast_divide32.html3.tmp && mv -f fast_divide32.html3.tmp fast_divide32.html3;  fi
--- all-man5 ---
--- elf.html5 ---
#    format  man5/elf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  elf.5 > elf.html5.tmp &&  mv -f elf.html5.tmp elf.html5;  else  groff -Tlatin1 -mdoc2html elf.5   > elf.html5.tmp && mv -f elf.html5.tmp elf.html5;  fi
--- all-man4 ---
--- adbkbd.html4 ---
#    format  man4/adbkbd.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  adbkbd.4 > adbkbd.html4.tmp &&  mv -f adbkbd.html4.tmp adbkbd.html4;  else  groff -Tlatin1 -mdoc2html adbkbd.4   > adbkbd.html4.tmp && mv -f adbkbd.html4.tmp adbkbd.html4;  fi
--- all-man3 ---
--- ffs32.html3 ---
#    format  man3/ffs32.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ffs32.3 > ffs32.html3.tmp &&  mv -f ffs32.html3.tmp ffs32.html3;  else  groff -Tlatin1 -mdoc2html ffs32.3   > ffs32.html3.tmp && mv -f ffs32.html3.tmp ffs32.html3;  fi
--- all-man5 ---
--- ethers.html5 ---
#    format  man5/ethers.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ethers.5 > ethers.html5.tmp &&  mv -f ethers.html5.tmp ethers.html5;  else  groff -Tlatin1 -mdoc2html ethers.5   > ethers.html5.tmp && mv -f ethers.html5.tmp ethers.html5;  fi
--- all-man4 ---
--- adbms.html4 ---
#    format  man4/adbms.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  adbms.4 > adbms.html4.tmp &&  mv -f adbms.html4.tmp adbms.html4;  else  groff -Tlatin1 -mdoc2html adbms.4   > adbms.html4.tmp && mv -f adbms.html4.tmp adbms.html4;  fi
--- all-man3 ---
--- gcq.html3 ---
#    format  man3/gcq.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gcq.3 > gcq.html3.tmp &&  mv -f gcq.html3.tmp gcq.html3;  else  groff -Tlatin1 -mdoc2html gcq.3   > gcq.html3.tmp && mv -f gcq.html3.tmp gcq.html3;  fi
--- all-man5 ---
--- floppytab.html5 ---
#    format  man5/floppytab.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  floppytab.5 > floppytab.html5.tmp &&  mv -f floppytab.html5.tmp floppytab.html5;  else  groff -Tlatin1 -mdoc2html floppytab.5   > floppytab.html5.tmp && mv -f floppytab.html5.tmp floppytab.html5;  fi
--- all-man4 ---
--- adc.html4 ---
#    format  man4/adc.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  adc.4 > adc.html4.tmp &&  mv -f adc.html4.tmp adc.html4;  else  groff -Tlatin1 -mdoc2html adc.4   > adc.html4.tmp && mv -f adc.html4.tmp adc.html4;  fi
--- all-man5 ---
--- forward.html5 ---
--- all-man3 ---
--- ilog2.html3 ---
--- all-man5 ---
#    format  man5/forward.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  forward.5 > forward.html5.tmp &&  mv -f forward.html5.tmp forward.html5;  else  groff -Tlatin1 -mdoc2html forward.5   > forward.html5.tmp && mv -f forward.html5.tmp forward.html5;  fi
--- all-man3 ---
#    format  man3/ilog2.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ilog2.3 > ilog2.html3.tmp &&  mv -f ilog2.html3.tmp ilog2.html3;  else  groff -Tlatin1 -mdoc2html ilog2.3   > ilog2.html3.tmp && mv -f ilog2.html3.tmp ilog2.html3;  fi
--- all-man4 ---
--- adm1026hm.html4 ---
#    format  man4/adm1026hm.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  adm1026hm.4 > adm1026hm.html4.tmp &&  mv -f adm1026hm.html4.tmp adm1026hm.html4;  else  groff -Tlatin1 -mdoc2html adm1026hm.4   > adm1026hm.html4.tmp && mv -f adm1026hm.html4.tmp adm1026hm.html4;  fi
--- all-man5 ---
--- fs.html5 ---
--- all-man3 ---
--- intro.html3 ---
--- all-man5 ---
#    format  man5/fs.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fs.5 > fs.html5.tmp &&  mv -f fs.html5.tmp fs.html5;  else  groff -Tlatin1 -mdoc2html fs.5   > fs.html5.tmp && mv -f fs.html5.tmp fs.html5;  fi
--- all-man3 ---
#    format  man3/intro.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  intro.3 > intro.html3.tmp &&  mv -f intro.html3.tmp intro.html3;  else  groff -Tlatin1 -mdoc2html intro.3   > intro.html3.tmp && mv -f intro.html3.tmp intro.html3;  fi
--- all-man4 ---
--- admtemp.html4 ---
#    format  man4/admtemp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  admtemp.4 > admtemp.html4.tmp &&  mv -f admtemp.html4.tmp admtemp.html4;  else  groff -Tlatin1 -mdoc2html admtemp.4   > admtemp.html4.tmp && mv -f admtemp.html4.tmp admtemp.html4;  fi
--- all-man0 ---
grops:<standard input> (<standard input>):2999: warning: no final 'x stop' command
--- all-man3 ---
--- inttypes.html3 ---
--- all-man5 ---
--- fstab.html5 ---
--- all-man3 ---
#    format  man3/inttypes.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  inttypes.3 > inttypes.html3.tmp &&  mv -f inttypes.html3.tmp inttypes.html3;  else  groff -Tlatin1 -mdoc2html inttypes.3   > inttypes.html3.tmp && mv -f inttypes.html3.tmp inttypes.html3;  fi
--- all-man5 ---
#    format  man5/fstab.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fstab.5 > fstab.html5.tmp &&  mv -f fstab.html5.tmp fstab.html5;  else  groff -Tlatin1 -mdoc2html fstab.5   > fstab.html5.tmp && mv -f fstab.html5.tmp fstab.html5;  fi
--- all-man4 ---
--- adv.html4 ---
#    format  man4/adv.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  adv.4 > adv.html4.tmp &&  mv -f adv.html4.tmp adv.html4;  else  groff -Tlatin1 -mdoc2html adv.4   > adv.html4.tmp && mv -f adv.html4.tmp adv.html4;  fi
--- all-man3 ---
--- iso646.html3 ---
--- all-man5 ---
--- genassym.cf.html5 ---
--- all-man0 ---
../man4/man4.acorn32/intro.4
--- all-man3 ---
#    format  man3/iso646.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  iso646.3 > iso646.html3.tmp &&  mv -f iso646.html3.tmp iso646.html3;  else  groff -Tlatin1 -mdoc2html iso646.3   > iso646.html3.tmp && mv -f iso646.html3.tmp iso646.html3;  fi
--- all-man5 ---
#    format  man5/genassym.cf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  genassym.cf.5 > genassym.cf.html5.tmp &&  mv -f genassym.cf.html5.tmp genassym.cf.html5;  else  groff -Tlatin1 -mdoc2html genassym.cf.5   > genassym.cf.html5.tmp && mv -f genassym.cf.html5.tmp genassym.cf.html5;  fi
--- all-man4 ---
--- adw.html4 ---
#    format  man4/adw.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  adw.4 > adw.html4.tmp &&  mv -f adw.html4.tmp adw.html4;  else  groff -Tlatin1 -mdoc2html adw.4   > adw.html4.tmp && mv -f adw.html4.tmp adw.html4;  fi
--- all-man3 ---
--- limits.html3 ---
#    format  man3/limits.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  limits.3 > limits.html3.tmp &&  mv -f limits.html3.tmp limits.html3;  else  groff -Tlatin1 -mdoc2html limits.3   > limits.html3.tmp && mv -f limits.html3.tmp limits.html3;  fi
--- all-man5 ---
--- gpio.conf.html5 ---
--- all-man4 ---
--- age.html4 ---
--- all-man5 ---
#    format  man5/gpio.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpio.conf.5 > gpio.conf.html5.tmp &&  mv -f gpio.conf.html5.tmp gpio.conf.html5;  else  groff -Tlatin1 -mdoc2html gpio.conf.5   > gpio.conf.html5.tmp && mv -f gpio.conf.html5.tmp gpio.conf.html5;  fi
--- all-man4 ---
#    format  man4/age.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  age.4 > age.html4.tmp &&  mv -f age.html4.tmp age.html4;  else  groff -Tlatin1 -mdoc2html age.4   > age.html4.tmp && mv -f age.html4.tmp age.html4;  fi
--- all-man3 ---
--- makedev.html3 ---
#    format  man3/makedev.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  makedev.3 > makedev.html3.tmp &&  mv -f makedev.html3.tmp makedev.html3;  else  groff -Tlatin1 -mdoc2html makedev.3   > makedev.html3.tmp && mv -f makedev.html3.tmp makedev.html3;  fi
--- all-man5 ---
--- group.html5 ---
--- all-man4 ---
--- agp.html4 ---
--- all-man5 ---
#    format  man5/group.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  group.5 > group.html5.tmp &&  mv -f group.html5.tmp group.html5;  else  groff -Tlatin1 -mdoc2html group.5   > group.html5.tmp && mv -f group.html5.tmp group.html5;  fi
--- all-man4 ---
#    format  man4/agp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  agp.4 > agp.html4.tmp &&  mv -f agp.html4.tmp agp.html4;  else  groff -Tlatin1 -mdoc2html agp.4   > agp.html4.tmp && mv -f agp.html4.tmp agp.html4;  fi
--- all-man3 ---
--- offsetof.html3 ---
#    format  man3/offsetof.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  offsetof.3 > offsetof.html3.tmp &&  mv -f offsetof.html3.tmp offsetof.html3;  else  groff -Tlatin1 -mdoc2html offsetof.3   > offsetof.html3.tmp && mv -f offsetof.html3.tmp offsetof.html3;  fi
--- all-man4 ---
--- agr.html4 ---
--- all-man5 ---
--- hesiod.conf.html5 ---
--- all-man4 ---
#    format  man4/agr.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  agr.4 > agr.html4.tmp &&  mv -f agr.html4.tmp agr.html4;  else  groff -Tlatin1 -mdoc2html agr.4   > agr.html4.tmp && mv -f agr.html4.tmp agr.html4;  fi
--- all-man5 ---
#    format  man5/hesiod.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hesiod.conf.5 > hesiod.conf.html5.tmp &&  mv -f hesiod.conf.html5.tmp hesiod.conf.html5;  else  groff -Tlatin1 -mdoc2html hesiod.conf.5   > hesiod.conf.html5.tmp && mv -f hesiod.conf.html5.tmp hesiod.conf.html5;  fi
--- all-man3 ---
--- param.html3 ---
#    format  man3/param.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  param.3 > param.html3.tmp &&  mv -f param.html3.tmp param.html3;  else  groff -Tlatin1 -mdoc2html param.3   > param.html3.tmp && mv -f param.html3.tmp param.html3;  fi
--- all-man4 ---
--- ahb.html4 ---
--- all-man5 ---
--- hosts.html5 ---
#    format  man5/hosts.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hosts.5 > hosts.html5.tmp &&  mv -f hosts.html5.tmp hosts.html5;  else  groff -Tlatin1 -mdoc2html hosts.5   > hosts.html5.tmp && mv -f hosts.html5.tmp hosts.html5;  fi
--- all-man4 ---
#    format  man4/ahb.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ahb.4 > ahb.html4.tmp &&  mv -f ahb.html4.tmp ahb.html4;  else  groff -Tlatin1 -mdoc2html ahb.4   > ahb.html4.tmp && mv -f ahb.html4.tmp ahb.html4;  fi
--- all-man3 ---
--- paths.html3 ---
#    format  man3/paths.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  paths.3 > paths.html3.tmp &&  mv -f paths.html3.tmp paths.html3;  else  groff -Tlatin1 -mdoc2html paths.3   > paths.html3.tmp && mv -f paths.html3.tmp paths.html3;  fi
--- all-man4 ---
--- ahc.html4 ---
--- all-man5 ---
--- hosts.equiv.html5 ---
#    format  man5/hosts.equiv.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hosts.equiv.5 > hosts.equiv.html5.tmp &&  mv -f hosts.equiv.html5.tmp hosts.equiv.html5;  else  groff -Tlatin1 -mdoc2html hosts.equiv.5   > hosts.equiv.html5.tmp && mv -f hosts.equiv.html5.tmp hosts.equiv.html5;  fi
--- all-man4 ---
#    format  man4/ahc.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ahc.4 > ahc.html4.tmp &&  mv -f ahc.html4.tmp ahc.html4;  else  groff -Tlatin1 -mdoc2html ahc.4   > ahc.html4.tmp && mv -f ahc.html4.tmp ahc.html4;  fi
--- all-man3 ---
--- queue.html3 ---
#    format  man3/queue.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  queue.3 > queue.html3.tmp &&  mv -f queue.html3.tmp queue.html3;  else  groff -Tlatin1 -mdoc2html queue.3   > queue.html3.tmp && mv -f queue.html3.tmp queue.html3;  fi
--- all-man5 ---
--- ifaliases.html5 ---
--- all-man4 ---
--- ahcisata.html4 ---
--- all-man5 ---
#    format  man5/ifaliases.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ifaliases.5 > ifaliases.html5.tmp &&  mv -f ifaliases.html5.tmp ifaliases.html5;  else  groff -Tlatin1 -mdoc2html ifaliases.5   > ifaliases.html5.tmp && mv -f ifaliases.html5.tmp ifaliases.html5;  fi
--- all-man4 ---
#    format  man4/ahcisata.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ahcisata.4 > ahcisata.html4.tmp &&  mv -f ahcisata.html4.tmp ahcisata.html4;  else  groff -Tlatin1 -mdoc2html ahcisata.4   > ahcisata.html4.tmp && mv -f ahcisata.html4.tmp ahcisata.html4;  fi
--- all-man5 ---
--- ifconfig.if.html5 ---
--- all-man4 ---
--- ahd.html4 ---
--- all-man3 ---
--- rbtree.html3 ---
--- all-man4 ---
#    format  man4/ahd.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ahd.4 > ahd.html4.tmp &&  mv -f ahd.html4.tmp ahd.html4;  else  groff -Tlatin1 -mdoc2html ahd.4   > ahd.html4.tmp && mv -f ahd.html4.tmp ahd.html4;  fi
--- all-man3 ---
#    format  man3/rbtree.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  rbtree.3 > rbtree.html3.tmp &&  mv -f rbtree.html3.tmp rbtree.html3;  else  groff -Tlatin1 -mdoc2html rbtree.3   > rbtree.html3.tmp && mv -f rbtree.html3.tmp rbtree.html3;  fi
--- all-man5 ---
#    format  man5/ifconfig.if.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ifconfig.if.5 > ifconfig.if.html5.tmp &&  mv -f ifconfig.if.html5.tmp ifconfig.if.html5;  else  groff -Tlatin1 -mdoc2html ifconfig.if.5   > ifconfig.if.html5.tmp && mv -f ifconfig.if.html5.tmp ifconfig.if.html5;  fi
--- all-man0 ---
../man4/man4.alpha/intro.4
--- all-man3 ---
--- sigevent.html3 ---
--- all-man5 ---
--- intro.html5 ---
--- all-man3 ---
#    format  man3/sigevent.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  sigevent.3 > sigevent.html3.tmp &&  mv -f sigevent.html3.tmp sigevent.html3;  else  groff -Tlatin1 -mdoc2html sigevent.3   > sigevent.html3.tmp && mv -f sigevent.html3.tmp sigevent.html3;  fi
--- all-man4 ---
--- aibs.html4 ---
--- all-man5 ---
#    format  man5/intro.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  intro.5 > intro.html5.tmp &&  mv -f intro.html5.tmp intro.html5;  else  groff -Tlatin1 -mdoc2html intro.5   > intro.html5.tmp && mv -f intro.html5.tmp intro.html5;  fi
--- all-man4 ---
#    format  man4/aibs.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  aibs.4 > aibs.html4.tmp &&  mv -f aibs.html4.tmp aibs.html4;  else  groff -Tlatin1 -mdoc2html aibs.4   > aibs.html4.tmp && mv -f aibs.html4.tmp aibs.html4;  fi
--- all-man5 ---
--- ipsec.conf.html5 ---
--- all-man4 ---
--- alc.html4 ---
--- all-man3 ---
--- stdarg.html3 ---
#    format  man3/stdarg.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  stdarg.3 > stdarg.html3.tmp &&  mv -f stdarg.html3.tmp stdarg.html3;  else  groff -Tlatin1 -mdoc2html stdarg.3   > stdarg.html3.tmp && mv -f stdarg.html3.tmp stdarg.html3;  fi
--- all-man5 ---
#    format  man5/ipsec.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ipsec.conf.5 > ipsec.conf.html5.tmp &&  mv -f ipsec.conf.html5.tmp ipsec.conf.html5;  else  groff -Tlatin1 -mdoc2html ipsec.conf.5   > ipsec.conf.html5.tmp && mv -f ipsec.conf.html5.tmp ipsec.conf.html5;  fi
--- all-man4 ---
#    format  man4/alc.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  alc.4 > alc.html4.tmp &&  mv -f alc.html4.tmp alc.html4;  else  groff -Tlatin1 -mdoc2html alc.4   > alc.html4.tmp && mv -f alc.html4.tmp alc.html4;  fi
--- ale.html4 ---
--- all-man5 ---
--- ld.so.conf.html5 ---
--- all-man3 ---
--- stdbool.html3 ---
--- all-man5 ---
#    format  man5/ld.so.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ld.so.conf.5 > ld.so.conf.html5.tmp &&  mv -f ld.so.conf.html5.tmp ld.so.conf.html5;  else  groff -Tlatin1 -mdoc2html ld.so.conf.5   > ld.so.conf.html5.tmp && mv -f ld.so.conf.html5.tmp ld.so.conf.html5;  fi
--- all-man4 ---
#    format  man4/ale.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ale.4 > ale.html4.tmp &&  mv -f ale.html4.tmp ale.html4;  else  groff -Tlatin1 -mdoc2html ale.4   > ale.html4.tmp && mv -f ale.html4.tmp ale.html4;  fi
--- all-man3 ---
#    format  man3/stdbool.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  stdbool.3 > stdbool.html3.tmp &&  mv -f stdbool.html3.tmp stdbool.html3;  else  groff -Tlatin1 -mdoc2html stdbool.3   > stdbool.html3.tmp && mv -f stdbool.html3.tmp stdbool.html3;  fi
--- all-man4 ---
--- alipm.html4 ---
--- all-man3 ---
--- stddef.html3 ---
--- all-man5 ---
--- link.html5 ---
--- all-man3 ---
#    format  man3/stddef.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  stddef.3 > stddef.html3.tmp &&  mv -f stddef.html3.tmp stddef.html3;  else  groff -Tlatin1 -mdoc2html stddef.3   > stddef.html3.tmp && mv -f stddef.html3.tmp stddef.html3;  fi
--- all-man5 ---
#    format  man5/link.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  link.5 > link.html5.tmp &&  mv -f link.html5.tmp link.html5;  else  groff -Tlatin1 -mdoc2html link.5   > link.html5.tmp && mv -f link.html5.tmp link.html5;  fi
--- all-man4 ---
#    format  man4/alipm.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  alipm.4 > alipm.html4.tmp &&  mv -f alipm.html4.tmp alipm.html4;  else  groff -Tlatin1 -mdoc2html alipm.4   > alipm.html4.tmp && mv -f alipm.html4.tmp alipm.html4;  fi
--- all-man3 ---
--- stdint.html3 ---
--- all-man4 ---
--- altmem.html4 ---
--- all-man3 ---
#    format  man3/stdint.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  stdint.3 > stdint.html3.tmp &&  mv -f stdint.html3.tmp stdint.html3;  else  groff -Tlatin1 -mdoc2html stdint.3   > stdint.html3.tmp && mv -f stdint.html3.tmp stdint.html3;  fi
--- all-man4 ---
#    format  man4/altmem.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  altmem.4 > altmem.html4.tmp &&  mv -f altmem.html4.tmp altmem.html4;  else  groff -Tlatin1 -mdoc2html altmem.4   > altmem.html4.tmp && mv -f altmem.html4.tmp altmem.html4;  fi
--- all-man5 ---
--- locale.alias.html5 ---
#    format  man5/locale.alias.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  locale.alias.5 > locale.alias.html5.tmp &&  mv -f locale.alias.html5.tmp locale.alias.html5;  else  groff -Tlatin1 -mdoc2html locale.alias.5   > locale.alias.html5.tmp && mv -f locale.alias.html5.tmp locale.alias.html5;  fi
--- all-man3 ---
--- stdlib.html3 ---
--- all-man4 ---
--- altq.html4 ---
--- all-man3 ---
#    format  man3/stdlib.html3
--- all-man4 ---
#    format  man4/altq.html4
--- all-man3 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  stdlib.3 > stdlib.html3.tmp &&  mv -f stdlib.html3.tmp stdlib.html3;  else  groff -Tlatin1 -mdoc2html stdlib.3   > stdlib.html3.tmp && mv -f stdlib.html3.tmp stdlib.html3;  fi
--- all-man4 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  altq.4 > altq.html4.tmp &&  mv -f altq.html4.tmp altq.html4;  else  groff -Tlatin1 -mdoc2html altq.4   > altq.html4.tmp && mv -f altq.html4.tmp altq.html4;  fi
--- all-man5 ---
--- locate.conf.html5 ---
#    format  man5/locate.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  locate.conf.5 > locate.conf.html5.tmp &&  mv -f locate.conf.html5.tmp locate.conf.html5;  else  groff -Tlatin1 -mdoc2html locate.conf.5   > locate.conf.html5.tmp && mv -f locate.conf.html5.tmp locate.conf.html5;  fi
--- all-man4 ---
--- am2315temp.html4 ---
--- all-man3 ---
--- sysexits.html3 ---
--- all-man4 ---
#    format  man4/am2315temp.html4
--- all-man3 ---
#    format  man3/sysexits.html3
--- all-man4 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  am2315temp.4 > am2315temp.html4.tmp &&  mv -f am2315temp.html4.tmp am2315temp.html4;  else  groff -Tlatin1 -mdoc2html am2315temp.4   > am2315temp.html4.tmp && mv -f am2315temp.html4.tmp am2315temp.html4;  fi
--- all-man3 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  sysexits.3 > sysexits.html3.tmp &&  mv -f sysexits.html3.tmp sysexits.html3;  else  groff -Tlatin1 -mdoc2html sysexits.3   > sysexits.html3.tmp && mv -f sysexits.html3.tmp sysexits.html3;  fi
--- all-man5 ---
--- login.conf.html5 ---
#    format  man5/login.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  login.conf.5 > login.conf.html5.tmp &&  mv -f login.conf.html5.tmp login.conf.html5;  else  groff -Tlatin1 -mdoc2html login.conf.5   > login.conf.html5.tmp && mv -f login.conf.html5.tmp login.conf.html5;  fi
--- all-man3 ---
--- tgmath.html3 ---
--- all-man4 ---
--- amdpm.html4 ---
--- all-man3 ---
#    format  man3/tgmath.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  tgmath.3 > tgmath.html3.tmp &&  mv -f tgmath.html3.tmp tgmath.html3;  else  groff -Tlatin1 -mdoc2html tgmath.3   > tgmath.html3.tmp && mv -f tgmath.html3.tmp tgmath.html3;  fi
--- all-man4 ---
#    format  man4/amdpm.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  amdpm.4 > amdpm.html4.tmp &&  mv -f amdpm.html4.tmp amdpm.html4;  else  groff -Tlatin1 -mdoc2html amdpm.4   > amdpm.html4.tmp && mv -f amdpm.html4.tmp amdpm.html4;  fi
--- all-man5 ---
--- mixerctl.conf.html5 ---
#    format  man5/mixerctl.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  mixerctl.conf.5 > mixerctl.conf.html5.tmp &&  mv -f mixerctl.conf.html5.tmp mixerctl.conf.html5;  else  groff -Tlatin1 -mdoc2html mixerctl.conf.5   > mixerctl.conf.html5.tmp && mv -f mixerctl.conf.html5.tmp mixerctl.conf.html5;  fi
--- all-man3 ---
--- timeradd.html3 ---
--- all-man4 ---
--- amdtemp.html4 ---
--- all-man3 ---
#    format  man3/timeradd.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  timeradd.3 > timeradd.html3.tmp &&  mv -f timeradd.html3.tmp timeradd.html3;  else  groff -Tlatin1 -mdoc2html timeradd.3   > timeradd.html3.tmp && mv -f timeradd.html3.tmp timeradd.html3;  fi
--- all-man4 ---
#    format  man4/amdtemp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  amdtemp.4 > amdtemp.html4.tmp &&  mv -f amdtemp.html4.tmp amdtemp.html4;  else  groff -Tlatin1 -mdoc2html amdtemp.4   > amdtemp.html4.tmp && mv -f amdtemp.html4.tmp amdtemp.html4;  fi
--- all-man5 ---
--- modules.conf.html5 ---
#    format  man5/modules.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  modules.conf.5 > modules.conf.html5.tmp &&  mv -f modules.conf.html5.tmp modules.conf.html5;  else  groff -Tlatin1 -mdoc2html modules.conf.5   > modules.conf.html5.tmp && mv -f modules.conf.html5.tmp modules.conf.html5;  fi
--- all-man3 ---
--- timeval.html3 ---
--- all-man4 ---
--- amhphy.html4 ---
--- all-man3 ---
#    format  man3/timeval.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  timeval.3 > timeval.html3.tmp &&  mv -f timeval.html3.tmp timeval.html3;  else  groff -Tlatin1 -mdoc2html timeval.3   > timeval.html3.tmp && mv -f timeval.html3.tmp timeval.html3;  fi
--- all-man4 ---
#    format  man4/amhphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  amhphy.4 > amhphy.html4.tmp &&  mv -f amhphy.html4.tmp amhphy.html4;  else  groff -Tlatin1 -mdoc2html amhphy.4   > amhphy.html4.tmp && mv -f amhphy.html4.tmp amhphy.html4;  fi
--- all-man5 ---
--- mk.conf.html5 ---
#    format  man5/mk.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  mk.conf.5 > mk.conf.html5.tmp &&  mv -f mk.conf.html5.tmp mk.conf.html5;  else  groff -Tlatin1 -mdoc2html mk.conf.5   > mk.conf.html5.tmp && mv -f mk.conf.html5.tmp mk.conf.html5;  fi
--- all-man3 ---
--- tm.html3 ---
--- all-man4 ---
--- amr.html4 ---
--- all-man3 ---
#    format  man3/tm.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  tm.3 > tm.html3.tmp &&  mv -f tm.html3.tmp tm.html3;  else  groff -Tlatin1 -mdoc2html tm.3   > tm.html3.tmp && mv -f tm.html3.tmp tm.html3;  fi
--- all-man4 ---
#    format  man4/amr.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  amr.4 > amr.html4.tmp &&  mv -f amr.html4.tmp amr.html4;  else  groff -Tlatin1 -mdoc2html amr.4   > amr.html4.tmp && mv -f amr.html4.tmp amr.html4;  fi
--- all-man5 ---
--- monthly.html5 ---
--- all-man4 ---
--- aps.html4 ---
--- all-man3 ---
--- tree.html3 ---
--- all-man5 ---
#    format  man5/monthly.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  monthly.5 > monthly.html5.tmp &&  mv -f monthly.html5.tmp monthly.html5;  else  groff -Tlatin1 -mdoc2html monthly.5   > monthly.html5.tmp && mv -f monthly.html5.tmp monthly.html5;  fi
--- all-man3 ---
#    format  man3/tree.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  tree.3 > tree.html3.tmp &&  mv -f tree.html3.tmp tree.html3;  else  groff -Tlatin1 -mdoc2html tree.3   > tree.html3.tmp && mv -f tree.html3.tmp tree.html3;  fi
--- all-man4 ---
#    format  man4/aps.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  aps.4 > aps.html4.tmp &&  mv -f aps.html4.tmp aps.html4;  else  groff -Tlatin1 -mdoc2html aps.4   > aps.html4.tmp && mv -f aps.html4.tmp aps.html4;  fi
--- all-man0 ---
../man4/man4.amiga/intro.4
--- all-man5 ---
--- motd.html5 ---
--- all-man4 ---
--- asus.html4 ---
--- all-man5 ---
#    format  man5/motd.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  motd.5 > motd.html5.tmp &&  mv -f motd.html5.tmp motd.html5;  else  groff -Tlatin1 -mdoc2html motd.5   > motd.html5.tmp && mv -f motd.html5.tmp motd.html5;  fi
--- all-man3 ---
--- typeof.html3 ---
--- all-man4 ---
#    format  man4/asus.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  asus.4 > asus.html4.tmp &&  mv -f asus.html4.tmp asus.html4;  else  groff -Tlatin1 -mdoc2html asus.4   > asus.html4.tmp && mv -f asus.html4.tmp asus.html4;  fi
--- all-man3 ---
#    format  man3/typeof.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  typeof.3 > typeof.html3.tmp &&  mv -f typeof.html3.tmp typeof.html3;  else  groff -Tlatin1 -mdoc2html typeof.3   > typeof.html3.tmp && mv -f typeof.html3.tmp typeof.html3;  fi
--- all-man5 ---
--- netconfig.html5 ---
--- all-man4 ---
--- an.html4 ---
--- all-man5 ---
#    format  man5/netconfig.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  netconfig.5 > netconfig.html5.tmp &&  mv -f netconfig.html5.tmp netconfig.html5;  else  groff -Tlatin1 -mdoc2html netconfig.5   > netconfig.html5.tmp && mv -f netconfig.html5.tmp netconfig.html5;  fi
--- all-man3 ---
--- types.html3 ---
--- all-man4 ---
#    format  man4/an.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  an.4 > an.html4.tmp &&  mv -f an.html4.tmp an.html4;  else  groff -Tlatin1 -mdoc2html an.4   > an.html4.tmp && mv -f an.html4.tmp an.html4;  fi
--- all-man3 ---
#    format  man3/types.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  types.3 > types.html3.tmp &&  mv -f types.html3.tmp types.html3;  else  groff -Tlatin1 -mdoc2html types.3   > types.html3.tmp && mv -f types.html3.tmp types.html3;  fi
--- all-man5 ---
--- netgroup.html5 ---
--- all-man4 ---
--- aq.html4 ---
--- all-man5 ---
#    format  man5/netgroup.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  netgroup.5 > netgroup.html5.tmp &&  mv -f netgroup.html5.tmp netgroup.html5;  else  groff -Tlatin1 -mdoc2html netgroup.5   > netgroup.html5.tmp && mv -f netgroup.html5.tmp netgroup.html5;  fi
--- all-man4 ---
#    format  man4/aq.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  aq.4 > aq.html4.tmp &&  mv -f aq.html4.tmp aq.html4;  else  groff -Tlatin1 -mdoc2html aq.4   > aq.html4.tmp && mv -f aq.html4.tmp aq.html4;  fi
--- all-man3 ---
--- unistd.html3 ---
#    format  man3/unistd.html3
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  unistd.3 > unistd.html3.tmp &&  mv -f unistd.html3.tmp unistd.html3;  else  groff -Tlatin1 -mdoc2html unistd.3   > unistd.html3.tmp && mv -f unistd.html3.tmp unistd.html3;  fi
--- all-man5 ---
--- networks.html5 ---
--- all-man4 ---
--- arcmsr.html4 ---
--- all-man5 ---
#    format  man5/networks.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  networks.5 > networks.html5.tmp &&  mv -f networks.html5.tmp networks.html5;  else  groff -Tlatin1 -mdoc2html networks.5   > networks.html5.tmp && mv -f networks.html5.tmp networks.html5;  fi
--- all-man4 ---
#    format  man4/arcmsr.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  arcmsr.4 > arcmsr.html4.tmp &&  mv -f arcmsr.html4.tmp arcmsr.html4;  else  groff -Tlatin1 -mdoc2html arcmsr.4   > arcmsr.html4.tmp && mv -f arcmsr.html4.tmp arcmsr.html4;  fi
--- all-man6 ---
all ===> man6
--- all-man5 ---
--- nologin.html5 ---
--- all-man4 ---
--- arcofi.html4 ---
--- all-man5 ---
#    format  man5/nologin.html5
--- all-man4 ---
#    format  man4/arcofi.html4
--- all-man5 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  nologin.5 > nologin.html5.tmp &&  mv -f nologin.html5.tmp nologin.html5;  else  groff -Tlatin1 -mdoc2html nologin.5   > nologin.html5.tmp && mv -f nologin.html5.tmp nologin.html5;  fi
--- all-man4 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  arcofi.4 > arcofi.html4.tmp &&  mv -f arcofi.html4.tmp arcofi.html4;  else  groff -Tlatin1 -mdoc2html arcofi.4   > arcofi.html4.tmp && mv -f arcofi.html4.tmp arcofi.html4;  fi
--- all-man6 ---
--- intro.html6 ---
#    format  man6/intro.html6
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  intro.6 > intro.html6.tmp &&  mv -f intro.html6.tmp intro.html6;  else  groff -Tlatin1 -mdoc2html intro.6   > intro.html6.tmp && mv -f intro.html6.tmp intro.html6;  fi
--- all-man5 ---
--- nsswitch.conf.html5 ---
--- all-man4 ---
--- aria.html4 ---
--- all-man5 ---
#    format  man5/nsswitch.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  nsswitch.conf.5 > nsswitch.conf.html5.tmp &&  mv -f nsswitch.conf.html5.tmp nsswitch.conf.html5;  else  groff -Tlatin1 -mdoc2html nsswitch.conf.5   > nsswitch.conf.html5.tmp && mv -f nsswitch.conf.html5.tmp nsswitch.conf.html5;  fi
--- all-man4 ---
#    format  man4/aria.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  aria.4 > aria.html4.tmp &&  mv -f aria.html4.tmp aria.html4;  else  groff -Tlatin1 -mdoc2html aria.4   > aria.html4.tmp && mv -f aria.html4.tmp aria.html4;  fi
--- all-man7 ---
all ===> man7
--- all-man4 ---
--- artsata.html4 ---
--- all-man5 ---
--- passwd.html5 ---
--- all-man4 ---
#    format  man4/artsata.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  artsata.4 > artsata.html4.tmp &&  mv -f artsata.html4.tmp artsata.html4;  else  groff -Tlatin1 -mdoc2html artsata.4   > artsata.html4.tmp && mv -f artsata.html4.tmp artsata.html4;  fi
--- all-man5 ---
#    format  man5/passwd.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  passwd.5 > passwd.html5.tmp &&  mv -f passwd.html5.tmp passwd.html5;  else  groff -Tlatin1 -mdoc2html passwd.5   > passwd.html5.tmp && mv -f passwd.html5.tmp passwd.html5;  fi
--- all-man7 ---
--- ascii.html7 ---
--- all-man4 ---
--- ata.html4 ---
--- all-man7 ---
#    format  man7/ascii.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ascii.7 > ascii.html7.tmp &&  mv -f ascii.html7.tmp ascii.html7;  else  groff -Tlatin1 -mdoc2html ascii.7   > ascii.html7.tmp && mv -f ascii.html7.tmp ascii.html7;  fi
--- all-man4 ---
#    format  man4/ata.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ata.4 > ata.html4.tmp &&  mv -f ata.html4.tmp ata.html4;  else  groff -Tlatin1 -mdoc2html ata.4   > ata.html4.tmp && mv -f ata.html4.tmp ata.html4;  fi
--- all-man5 ---
--- passwd.conf.html5 ---
#    format  man5/passwd.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  passwd.conf.5 > passwd.conf.html5.tmp &&  mv -f passwd.conf.html5.tmp passwd.conf.html5;  else  groff -Tlatin1 -mdoc2html passwd.conf.5   > passwd.conf.html5.tmp && mv -f passwd.conf.html5.tmp passwd.conf.html5;  fi
--- all-man4 ---
--- atalk.html4 ---
--- all-man0 ---
../man4/man4.arc/intro.4
--- all-man7 ---
--- c.html7 ---
--- all-man4 ---
#    format  man4/atalk.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  atalk.4 > atalk.html4.tmp &&  mv -f atalk.html4.tmp atalk.html4;  else  groff -Tlatin1 -mdoc2html atalk.4   > atalk.html4.tmp && mv -f atalk.html4.tmp atalk.html4;  fi
--- all-man7 ---
#    format  man7/c.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  c.7 > c.html7.tmp &&  mv -f c.html7.tmp c.html7;  else  groff -Tlatin1 -mdoc2html c.7   > c.html7.tmp && mv -f c.html7.tmp c.html7;  fi
--- all-man5 ---
--- phones.html5 ---
#    format  man5/phones.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  phones.5 > phones.html5.tmp &&  mv -f phones.html5.tmp phones.html5;  else  groff -Tlatin1 -mdoc2html phones.5   > phones.html5.tmp && mv -f phones.html5.tmp phones.html5;  fi
--- all-man4 ---
--- ataraid.html4 ---
#    format  man4/ataraid.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ataraid.4 > ataraid.html4.tmp &&  mv -f ataraid.html4.tmp ataraid.html4;  else  groff -Tlatin1 -mdoc2html ataraid.4   > ataraid.html4.tmp && mv -f ataraid.html4.tmp ataraid.html4;  fi
--- all-man7 ---
--- environ.html7 ---
--- all-man5 ---
--- printcap.html5 ---
--- all-man7 ---
#    format  man7/environ.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  environ.7 > environ.html7.tmp &&  mv -f environ.html7.tmp environ.html7;  else  groff -Tlatin1 -mdoc2html environ.7   > environ.html7.tmp && mv -f environ.html7.tmp environ.html7;  fi
--- all-man5 ---
#    format  man5/printcap.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  printcap.5 > printcap.html5.tmp &&  mv -f printcap.html5.tmp printcap.html5;  else  groff -Tlatin1 -mdoc2html printcap.5   > printcap.html5.tmp && mv -f printcap.html5.tmp printcap.html5;  fi
--- all-man4 ---
--- ath.html4 ---
#    format  man4/ath.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ath.4 > ath.html4.tmp &&  mv -f ath.html4.tmp ath.html4;  else  groff -Tlatin1 -mdoc2html ath.4   > ath.html4.tmp && mv -f ath.html4.tmp ath.html4;  fi
--- all-man7 ---
--- glob.html7 ---
--- all-man5 ---
--- protocols.html5 ---
--- all-man7 ---
#    format  man7/glob.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  glob.7 > glob.html7.tmp &&  mv -f glob.html7.tmp glob.html7;  else  groff -Tlatin1 -mdoc2html glob.7   > glob.html7.tmp && mv -f glob.html7.tmp glob.html7;  fi
--- all-man5 ---
#    format  man5/protocols.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  protocols.5 > protocols.html5.tmp &&  mv -f protocols.html5.tmp protocols.html5;  else  groff -Tlatin1 -mdoc2html protocols.5   > protocols.html5.tmp && mv -f protocols.html5.tmp protocols.html5;  fi
--- all-man4 ---
--- athn.html4 ---
#    format  man4/athn.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  athn.4 > athn.html4.tmp &&  mv -f athn.html4.tmp athn.html4;  else  groff -Tlatin1 -mdoc2html athn.4   > athn.html4.tmp && mv -f athn.html4.tmp athn.html4;  fi
--- all-man5 ---
--- ranlib.html5 ---
--- all-man7 ---
--- hier.html7 ---
--- all-man5 ---
#    format  man5/ranlib.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ranlib.5 > ranlib.html5.tmp &&  mv -f ranlib.html5.tmp ranlib.html5;  else  groff -Tlatin1 -mdoc2html ranlib.5   > ranlib.html5.tmp && mv -f ranlib.html5.tmp ranlib.html5;  fi
--- all-man7 ---
#    format  man7/hier.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hier.7 > hier.html7.tmp &&  mv -f hier.html7.tmp hier.html7;  else  groff -Tlatin1 -mdoc2html hier.7   > hier.html7.tmp && mv -f hier.html7.tmp hier.html7;  fi
--- all-man4 ---
--- atphy.html4 ---
#    format  man4/atphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  atphy.4 > atphy.html4.tmp &&  mv -f atphy.html4.tmp atphy.html4;  else  groff -Tlatin1 -mdoc2html atphy.4   > atphy.html4.tmp && mv -f atphy.html4.tmp atphy.html4;  fi
--- all-man5 ---
--- rc.conf.html5 ---
#    format  man5/rc.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  rc.conf.5 > rc.conf.html5.tmp &&  mv -f rc.conf.html5.tmp rc.conf.html5;  else  groff -Tlatin1 -mdoc2html rc.conf.5   > rc.conf.html5.tmp && mv -f rc.conf.html5.tmp rc.conf.html5;  fi
--- all-man7 ---
--- hostname.html7 ---
--- all-man4 ---
--- atppc.html4 ---
--- all-man7 ---
#    format  man7/hostname.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hostname.7 > hostname.html7.tmp &&  mv -f hostname.html7.tmp hostname.html7;  else  groff -Tlatin1 -mdoc2html hostname.7   > hostname.html7.tmp && mv -f hostname.html7.tmp hostname.html7;  fi
--- all-man4 ---
#    format  man4/atppc.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  atppc.4 > atppc.html4.tmp &&  mv -f atppc.html4.tmp atppc.html4;  else  groff -Tlatin1 -mdoc2html atppc.4   > atppc.html4.tmp && mv -f atppc.html4.tmp atppc.html4;  fi
--- all-man5 ---
--- remote.html5 ---
--- all-man7 ---
--- intro.html7 ---
--- all-man4 ---
--- attimer.html4 ---
--- all-man5 ---
#    format  man5/remote.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  remote.5 > remote.html5.tmp &&  mv -f remote.html5.tmp remote.html5;  else  groff -Tlatin1 -mdoc2html remote.5   > remote.html5.tmp && mv -f remote.html5.tmp remote.html5;  fi
--- all-man7 ---
#    format  man7/intro.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  intro.7 > intro.html7.tmp &&  mv -f intro.html7.tmp intro.html7;  else  groff -Tlatin1 -mdoc2html intro.7   > intro.html7.tmp && mv -f intro.html7.tmp intro.html7;  fi
--- all-man4 ---
#    format  man4/attimer.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  attimer.4 > attimer.html4.tmp &&  mv -f attimer.html4.tmp attimer.html4;  else  groff -Tlatin1 -mdoc2html attimer.4   > attimer.html4.tmp && mv -f attimer.html4.tmp attimer.html4;  fi
--- atw.html4 ---
--- all-man5 ---
--- resolv.conf.html5 ---
--- all-man7 ---
--- mailaddr.html7 ---
--- all-man4 ---
#    format  man4/atw.html4
--- all-man5 ---
#    format  man5/resolv.conf.html5
--- all-man4 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  atw.4 > atw.html4.tmp &&  mv -f atw.html4.tmp atw.html4;  else  groff -Tlatin1 -mdoc2html atw.4   > atw.html4.tmp && mv -f atw.html4.tmp atw.html4;  fi
--- all-man5 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  resolv.conf.5 > resolv.conf.html5.tmp &&  mv -f resolv.conf.html5.tmp resolv.conf.html5;  else  groff -Tlatin1 -mdoc2html resolv.conf.5   > resolv.conf.html5.tmp && mv -f resolv.conf.html5.tmp resolv.conf.html5;  fi
--- all-man7 ---
#    format  man7/mailaddr.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  mailaddr.7 > mailaddr.html7.tmp &&  mv -f mailaddr.html7.tmp mailaddr.html7;  else  groff -Tlatin1 -mdoc2html mailaddr.7   > mailaddr.html7.tmp && mv -f mailaddr.html7.tmp mailaddr.html7;  fi
--- module.html7 ---
--- all-man4 ---
--- auacer.html4 ---
--- all-man5 ---
--- route.conf.html5 ---
--- all-man4 ---
#    format  man4/auacer.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  auacer.4 > auacer.html4.tmp &&  mv -f auacer.html4.tmp auacer.html4;  else  groff -Tlatin1 -mdoc2html auacer.4   > auacer.html4.tmp && mv -f auacer.html4.tmp auacer.html4;  fi
--- all-man7 ---
#    format  man7/module.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  module.7 > module.html7.tmp &&  mv -f module.html7.tmp module.html7;  else  groff -Tlatin1 -mdoc2html module.7   > module.html7.tmp && mv -f module.html7.tmp module.html7;  fi
--- all-man5 ---
#    format  man5/route.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  route.conf.5 > route.conf.html5.tmp &&  mv -f route.conf.html5.tmp route.conf.html5;  else  groff -Tlatin1 -mdoc2html route.conf.5   > route.conf.html5.tmp && mv -f route.conf.html5.tmp route.conf.html5;  fi
--- all-man0 ---
../man4/man4.atari/intro.4
--- all-man5 ---
--- rpc.html5 ---
--- all-man4 ---
--- audio.html4 ---
--- all-man5 ---
#    format  man5/rpc.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  rpc.5 > rpc.html5.tmp &&  mv -f rpc.html5.tmp rpc.html5;  else  groff -Tlatin1 -mdoc2html rpc.5   > rpc.html5.tmp && mv -f rpc.html5.tmp rpc.html5;  fi
--- all-man7 ---
--- nls.html7 ---
--- all-man4 ---
#    format  man4/audio.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  audio.4 > audio.html4.tmp &&  mv -f audio.html4.tmp audio.html4;  else  groff -Tlatin1 -mdoc2html audio.4   > audio.html4.tmp && mv -f audio.html4.tmp audio.html4;  fi
--- all-man7 ---
#    format  man7/nls.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  nls.7 > nls.html7.tmp &&  mv -f nls.html7.tmp nls.html7;  else  groff -Tlatin1 -mdoc2html nls.7   > nls.html7.tmp && mv -f nls.html7.tmp nls.html7;  fi
--- all-man5 ---
--- security.conf.html5 ---
#    format  man5/security.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  security.conf.5 > security.conf.html5.tmp &&  mv -f security.conf.html5.tmp security.conf.html5;  else  groff -Tlatin1 -mdoc2html security.conf.5   > security.conf.html5.tmp && mv -f security.conf.html5.tmp security.conf.html5;  fi
--- all-man4 ---
--- audiocs.html4 ---
#    format  man4/audiocs.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  audiocs.4 > audiocs.html4.tmp &&  mv -f audiocs.html4.tmp audiocs.html4;  else  groff -Tlatin1 -mdoc2html audiocs.4   > audiocs.html4.tmp && mv -f audiocs.html4.tmp audiocs.html4;  fi
--- all-man7 ---
--- operator.html7 ---
#    format  man7/operator.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  operator.7 > operator.html7.tmp &&  mv -f operator.html7.tmp operator.html7;  else  groff -Tlatin1 -mdoc2html operator.7   > operator.html7.tmp && mv -f operator.html7.tmp operator.html7;  fi
--- all-man5 ---
--- services.html5 ---
#    format  man5/services.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  services.5 > services.html5.tmp &&  mv -f services.html5.tmp services.html5;  else  groff -Tlatin1 -mdoc2html services.5   > services.html5.tmp && mv -f services.html5.tmp services.html5;  fi
--- all-man4 ---
--- auich.html4 ---
#    format  man4/auich.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  auich.4 > auich.html4.tmp &&  mv -f auich.html4.tmp auich.html4;  else  groff -Tlatin1 -mdoc2html auich.4   > auich.html4.tmp && mv -f auich.html4.tmp auich.html4;  fi
--- all-man7 ---
--- orders.html7 ---
#    format  man7/orders.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  orders.7 > orders.html7.tmp &&  mv -f orders.html7.tmp orders.html7;  else  groff -Tlatin1 -mdoc2html orders.7   > orders.html7.tmp && mv -f orders.html7.tmp orders.html7;  fi
--- all-man5 ---
--- shells.html5 ---
#    format  man5/shells.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  shells.5 > shells.html5.tmp &&  mv -f shells.html5.tmp shells.html5;  else  groff -Tlatin1 -mdoc2html shells.5   > shells.html5.tmp && mv -f shells.html5.tmp shells.html5;  fi
--- all-man4 ---
--- auixp.html4 ---
#    format  man4/auixp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  auixp.4 > auixp.html4.tmp &&  mv -f auixp.html4.tmp auixp.html4;  else  groff -Tlatin1 -mdoc2html auixp.4   > auixp.html4.tmp && mv -f auixp.html4.tmp auixp.html4;  fi
--- all-man7 ---
--- pkgsrc.html7 ---
#    format  man7/pkgsrc.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  pkgsrc.7 > pkgsrc.html7.tmp &&  mv -f pkgsrc.html7.tmp pkgsrc.html7;  else  groff -Tlatin1 -mdoc2html pkgsrc.7   > pkgsrc.html7.tmp && mv -f pkgsrc.html7.tmp pkgsrc.html7;  fi
--- all-man5 ---
--- stab.html5 ---
#    format  man5/stab.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  stab.5 > stab.html5.tmp &&  mv -f stab.html5.tmp stab.html5;  else  groff -Tlatin1 -mdoc2html stab.5   > stab.html5.tmp && mv -f stab.html5.tmp stab.html5;  fi
--- all-man4 ---
--- autri.html4 ---
--- all-man7 ---
--- release.html7 ---
--- all-man4 ---
#    format  man4/autri.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  autri.4 > autri.html4.tmp &&  mv -f autri.html4.tmp autri.html4;  else  groff -Tlatin1 -mdoc2html autri.4   > autri.html4.tmp && mv -f autri.html4.tmp autri.html4;  fi
--- all-man7 ---
#    format  man7/release.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  release.7 > release.html7.tmp &&  mv -f release.html7.tmp release.html7;  else  groff -Tlatin1 -mdoc2html release.7   > release.html7.tmp && mv -f release.html7.tmp release.html7;  fi
--- all-man5 ---
--- statvfs.html5 ---
#    format  man5/statvfs.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  statvfs.5 > statvfs.html5.tmp &&  mv -f statvfs.html5.tmp statvfs.html5;  else  groff -Tlatin1 -mdoc2html statvfs.5   > statvfs.html5.tmp && mv -f statvfs.html5.tmp statvfs.html5;  fi
--- all-man4 ---
--- auvia.html4 ---
#    format  man4/auvia.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  auvia.4 > auvia.html4.tmp &&  mv -f auvia.html4.tmp auvia.html4;  else  groff -Tlatin1 -mdoc2html auvia.4   > auvia.html4.tmp && mv -f auvia.html4.tmp auvia.html4;  fi
--- all-man7 ---
--- rfc6056.html7 ---
#    format  man7/rfc6056.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  rfc6056.7 > rfc6056.html7.tmp &&  mv -f rfc6056.html7.tmp rfc6056.html7;  else  groff -Tlatin1 -mdoc2html rfc6056.7   > rfc6056.html7.tmp && mv -f rfc6056.html7.tmp rfc6056.html7;  fi
--- all-man5 ---
--- sysctl.conf.html5 ---
#    format  man5/sysctl.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  sysctl.conf.5 > sysctl.conf.html5.tmp &&  mv -f sysctl.conf.html5.tmp sysctl.conf.html5;  else  groff -Tlatin1 -mdoc2html sysctl.conf.5   > sysctl.conf.html5.tmp && mv -f sysctl.conf.html5.tmp sysctl.conf.html5;  fi
--- all-man4 ---
--- awi.html4 ---
#    format  man4/awi.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  awi.4 > awi.html4.tmp &&  mv -f awi.html4.tmp awi.html4;  else  groff -Tlatin1 -mdoc2html awi.4   > awi.html4.tmp && mv -f awi.html4.tmp awi.html4;  fi
--- all-man7 ---
--- security.html7 ---
#    format  man7/security.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  security.7 > security.html7.tmp &&  mv -f security.html7.tmp security.html7;  else  groff -Tlatin1 -mdoc2html security.7   > security.html7.tmp && mv -f security.html7.tmp security.html7;  fi
--- all-man0 ---
../man4/man4.cobalt/intro.4
--- all-man5 ---
--- ttyaction.html5 ---
#    format  man5/ttyaction.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ttyaction.5 > ttyaction.html5.tmp &&  mv -f ttyaction.html5.tmp ttyaction.html5;  else  groff -Tlatin1 -mdoc2html ttyaction.5   > ttyaction.html5.tmp && mv -f ttyaction.html5.tmp ttyaction.html5;  fi
--- all-man4 ---
--- azalia.html4 ---
#    format  man4/azalia.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  azalia.4 > azalia.html4.tmp &&  mv -f azalia.html4.tmp azalia.html4;  else  groff -Tlatin1 -mdoc2html azalia.4   > azalia.html4.tmp && mv -f azalia.html4.tmp azalia.html4;  fi
--- all-man7 ---
--- script.html7 ---
#    format  man7/script.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  script.7 > script.html7.tmp &&  mv -f script.html7.tmp script.html7;  else  groff -Tlatin1 -mdoc2html script.7   > script.html7.tmp && mv -f script.html7.tmp script.html7;  fi
--- all-man5 ---
--- utmp.html5 ---
#    format  man5/utmp.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  utmp.5 > utmp.html5.tmp &&  mv -f utmp.html5.tmp utmp.html5;  else  groff -Tlatin1 -mdoc2html utmp.5   > utmp.html5.tmp && mv -f utmp.html5.tmp utmp.html5;  fi
--- all-man4 ---
--- battery_pmu.html4 ---
#    format  man4/battery_pmu.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  battery_pmu.4 > battery_pmu.html4.tmp &&  mv -f battery_pmu.html4.tmp battery_pmu.html4;  else  groff -Tlatin1 -mdoc2html battery_pmu.4   > battery_pmu.html4.tmp && mv -f battery_pmu.html4.tmp battery_pmu.html4;  fi
--- all-man7 ---
--- setuid.html7 ---
--- all-man5 ---
--- utmpx.html5 ---
--- all-man7 ---
#    format  man7/setuid.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  setuid.7 > setuid.html7.tmp &&  mv -f setuid.html7.tmp setuid.html7;  else  groff -Tlatin1 -mdoc2html setuid.7   > setuid.html7.tmp && mv -f setuid.html7.tmp setuid.html7;  fi
--- all-man5 ---
#    format  man5/utmpx.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  utmpx.5 > utmpx.html5.tmp &&  mv -f utmpx.html5.tmp utmpx.html5;  else  groff -Tlatin1 -mdoc2html utmpx.5   > utmpx.html5.tmp && mv -f utmpx.html5.tmp utmpx.html5;  fi
--- all-man4 ---
--- bba.html4 ---
#    format  man4/bba.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bba.4 > bba.html4.tmp &&  mv -f bba.html4.tmp bba.html4;  else  groff -Tlatin1 -mdoc2html bba.4   > bba.html4.tmp && mv -f bba.html4.tmp bba.html4;  fi
--- all-man7 ---
--- signal.html7 ---
--- all-man5 ---
--- veriexec.html5 ---
#    format  man5/veriexec.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  veriexec.5 > veriexec.html5.tmp &&  mv -f veriexec.html5.tmp veriexec.html5;  else  groff -Tlatin1 -mdoc2html veriexec.5   > veriexec.html5.tmp && mv -f veriexec.html5.tmp veriexec.html5;  fi
--- all-man7 ---
#    format  man7/signal.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  signal.7 > signal.html7.tmp &&  mv -f signal.html7.tmp signal.html7;  else  groff -Tlatin1 -mdoc2html signal.7   > signal.html7.tmp && mv -f signal.html7.tmp signal.html7;  fi
--- all-man4 ---
--- bce.html4 ---
#    format  man4/bce.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bce.4 > bce.html4.tmp &&  mv -f bce.html4.tmp bce.html4;  else  groff -Tlatin1 -mdoc2html bce.4   > bce.html4.tmp && mv -f bce.html4.tmp bce.html4;  fi
--- all-man5 ---
--- weekly.html5 ---
#    format  man5/weekly.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  weekly.5 > weekly.html5.tmp &&  mv -f weekly.html5.tmp weekly.html5;  else  groff -Tlatin1 -mdoc2html weekly.5   > weekly.html5.tmp && mv -f weekly.html5.tmp weekly.html5;  fi
--- all-man7 ---
--- src.html7 ---
--- all-man4 ---
--- bcsp.html4 ---
--- all-man7 ---
#    format  man7/src.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  src.7 > src.html7.tmp &&  mv -f src.html7.tmp src.html7;  else  groff -Tlatin1 -mdoc2html src.7   > src.html7.tmp && mv -f src.html7.tmp src.html7;  fi
--- all-man4 ---
#    format  man4/bcsp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bcsp.4 > bcsp.html4.tmp &&  mv -f bcsp.html4.tmp bcsp.html4;  else  groff -Tlatin1 -mdoc2html bcsp.4   > bcsp.html4.tmp && mv -f bcsp.html4.tmp bcsp.html4;  fi
--- all-man5 ---
--- wscons.conf.html5 ---
#    format  man5/wscons.conf.html5
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  wscons.conf.5 > wscons.conf.html5.tmp &&  mv -f wscons.conf.html5.tmp wscons.conf.html5;  else  groff -Tlatin1 -mdoc2html wscons.conf.5   > wscons.conf.html5.tmp && mv -f wscons.conf.html5.tmp wscons.conf.html5;  fi
--- all-man4 ---
--- be.html4 ---
--- all-man7 ---
--- sticky.html7 ---
--- all-man4 ---
#    format  man4/be.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  be.4 > be.html4.tmp &&  mv -f be.html4.tmp be.html4;  else  groff -Tlatin1 -mdoc2html be.4   > be.html4.tmp && mv -f be.html4.tmp be.html4;  fi
--- all-man7 ---
#    format  man7/sticky.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  sticky.7 > sticky.html7.tmp &&  mv -f sticky.html7.tmp sticky.html7;  else  groff -Tlatin1 -mdoc2html sticky.7   > sticky.html7.tmp && mv -f sticky.html7.tmp sticky.html7;  fi
--- all-man8 ---
all ===> man8
--- all-man4 ---
--- bge.html4 ---
--- all-man7 ---
--- symlink.html7 ---
--- all-man4 ---
#    format  man4/bge.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bge.4 > bge.html4.tmp &&  mv -f bge.html4.tmp bge.html4;  else  groff -Tlatin1 -mdoc2html bge.4   > bge.html4.tmp && mv -f bge.html4.tmp bge.html4;  fi
--- all-man7 ---
#    format  man7/symlink.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  symlink.7 > symlink.html7.tmp &&  mv -f symlink.html7.tmp symlink.html7;  else  groff -Tlatin1 -mdoc2html symlink.7   > symlink.html7.tmp && mv -f symlink.html7.tmp symlink.html7;  fi
--- all-man4 ---
--- bnx.html4 ---
#    format  man4/bnx.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bnx.4 > bnx.html4.tmp &&  mv -f bnx.html4.tmp bnx.html4;  else  groff -Tlatin1 -mdoc2html bnx.4   > bnx.html4.tmp && mv -f bnx.html4.tmp bnx.html4;  fi
--- all-man7 ---
--- sysctl.html7 ---
#    format  man7/sysctl.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  sysctl.7 > sysctl.html7.tmp &&  mv -f sysctl.html7.tmp sysctl.html7;  else  groff -Tlatin1 -mdoc2html sysctl.7   > sysctl.html7.tmp && mv -f sysctl.html7.tmp sysctl.html7;  fi
--- all-man8 ---
--- MAKEDEV.html8 ---
--- all-man0 ---
../man4/man4.dreamcast/intro.4
--- all-man8 ---
#    format  man8/MAKEDEV.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  MAKEDEV.8 > MAKEDEV.html8.tmp &&  mv -f MAKEDEV.html8.tmp MAKEDEV.html8;  else  groff -Tlatin1 -mdoc2html MAKEDEV.8   > MAKEDEV.html8.tmp && mv -f MAKEDEV.html8.tmp MAKEDEV.html8;  fi
--- all-man4 ---
--- bha.html4 ---
#    format  man4/bha.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bha.4 > bha.html4.tmp &&  mv -f bha.html4.tmp bha.html4;  else  groff -Tlatin1 -mdoc2html bha.4   > bha.html4.tmp && mv -f bha.html4.tmp bha.html4;  fi
--- bio.html4 ---
--- all-man8 ---
--- MAKEDEV.local.html8 ---
--- all-man4 ---
#    format  man4/bio.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bio.4 > bio.html4.tmp &&  mv -f bio.html4.tmp bio.html4;  else  groff -Tlatin1 -mdoc2html bio.4   > bio.html4.tmp && mv -f bio.html4.tmp bio.html4;  fi
--- all-man8 ---
#    format  man8/MAKEDEV.local.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  MAKEDEV.local.8 > MAKEDEV.local.html8.tmp &&  mv -f MAKEDEV.local.html8.tmp MAKEDEV.local.html8;  else  groff -Tlatin1 -mdoc2html MAKEDEV.local.8   > MAKEDEV.local.html8.tmp && mv -f MAKEDEV.local.html8.tmp MAKEDEV.local.html8;  fi
--- all-man7 ---
--- tests.7 ---
--- all-man8 ---
--- afterboot.html8 ---
--- all-man4 ---
--- bktr.html4 ---
--- all-man7 ---
rm -f tests.7 && cp tests.atf.7 tests.7
--- all-man8 ---
#    format  man8/afterboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  afterboot.8 > afterboot.html8.tmp &&  mv -f afterboot.html8.tmp afterboot.html8;  else  groff -Tlatin1 -mdoc2html afterboot.8   > afterboot.html8.tmp && mv -f afterboot.html8.tmp afterboot.html8;  fi
--- all-man4 ---
#    format  man4/bktr.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bktr.4 > bktr.html4.tmp &&  mv -f bktr.html4.tmp bktr.html4;  else  groff -Tlatin1 -mdoc2html bktr.4   > bktr.html4.tmp && mv -f bktr.html4.tmp bktr.html4;  fi
--- all-man7 ---
--- tests.html7 ---
#    format  man7/tests.html7
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  tests.7 > tests.html7.tmp &&  mv -f tests.html7.tmp tests.html7;  else  groff -Tlatin1 -mdoc2html tests.7   > tests.html7.tmp && mv -f tests.html7.tmp tests.html7;  fi
--- all-man4 ---
--- bluetooth.html4 ---
--- all-man8 ---
--- boot.html8 ---
--- all-man4 ---
#    format  man4/bluetooth.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bluetooth.4 > bluetooth.html4.tmp &&  mv -f bluetooth.html4.tmp bluetooth.html4;  else  groff -Tlatin1 -mdoc2html bluetooth.4   > bluetooth.html4.tmp && mv -f bluetooth.html4.tmp bluetooth.html4;  fi
--- all-man8 ---
#    format  man8/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
all ===> man9
--- all-man4 ---
--- bmtphy.html4 ---
--- all-man8 ---
--- compat_30.html8 ---
--- all-man4 ---
#    format  man4/bmtphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bmtphy.4 > bmtphy.html4.tmp &&  mv -f bmtphy.html4.tmp bmtphy.html4;  else  groff -Tlatin1 -mdoc2html bmtphy.4   > bmtphy.html4.tmp && mv -f bmtphy.html4.tmp bmtphy.html4;  fi
--- all-man8 ---
#    format  man8/compat_30.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  compat_30.8 > compat_30.html8.tmp &&  mv -f compat_30.html8.tmp compat_30.html8;  else  groff -Tlatin1 -mdoc2html compat_30.8   > compat_30.html8.tmp && mv -f compat_30.html8.tmp compat_30.html8;  fi
--- all-man4 ---
--- bpf.html4 ---
--- all-man8 ---
--- compat_freebsd.html8 ---
--- all-man4 ---
#    format  man4/bpf.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bpf.4 > bpf.html4.tmp &&  mv -f bpf.html4.tmp bpf.html4;  else  groff -Tlatin1 -mdoc2html bpf.4   > bpf.html4.tmp && mv -f bpf.html4.tmp bpf.html4;  fi
--- all-man8 ---
#    format  man8/compat_freebsd.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  compat_freebsd.8 > compat_freebsd.html8.tmp &&  mv -f compat_freebsd.html8.tmp compat_freebsd.html8;  else  groff -Tlatin1 -mdoc2html compat_freebsd.8   > compat_freebsd.html8.tmp && mv -f compat_freebsd.html8.tmp compat_freebsd.html8;  fi
--- all-man0 ---
../man4/man4.emips/intro.4
--- all-man8 ---
--- compat_linux.html8 ---
#    format  man8/compat_linux.html8
--- all-man4 ---
--- bpfjit.html4 ---
--- all-man8 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  compat_linux.8 > compat_linux.html8.tmp &&  mv -f compat_linux.html8.tmp compat_linux.html8;  else  groff -Tlatin1 -mdoc2html compat_linux.8   > compat_linux.html8.tmp && mv -f compat_linux.html8.tmp compat_linux.html8;  fi
--- all-man4 ---
#    format  man4/bpfjit.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bpfjit.4 > bpfjit.html4.tmp &&  mv -f bpfjit.html4.tmp bpfjit.html4;  else  groff -Tlatin1 -mdoc2html bpfjit.4   > bpfjit.html4.tmp && mv -f bpfjit.html4.tmp bpfjit.html4;  fi
--- brgphy.html4 ---
--- all-man8 ---
--- compat_netbsd32.html8 ---
--- all-man4 ---
#    format  man4/brgphy.html4
--- all-man8 ---
#    format  man8/compat_netbsd32.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  compat_netbsd32.8 > compat_netbsd32.html8.tmp &&  mv -f compat_netbsd32.html8.tmp compat_netbsd32.html8;  else  groff -Tlatin1 -mdoc2html compat_netbsd32.8   > compat_netbsd32.html8.tmp && mv -f compat_netbsd32.html8.tmp compat_netbsd32.html8;  fi
--- all-man4 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  brgphy.4 > brgphy.html4.tmp &&  mv -f brgphy.html4.tmp brgphy.html4;  else  groff -Tlatin1 -mdoc2html brgphy.4   > brgphy.html4.tmp && mv -f brgphy.html4.tmp brgphy.html4;  fi
--- bridge.html4 ---
--- all-man8 ---
--- compat_sunos.html8 ---
--- all-man4 ---
#    format  man4/bridge.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bridge.4 > bridge.html4.tmp &&  mv -f bridge.html4.tmp bridge.html4;  else  groff -Tlatin1 -mdoc2html bridge.4   > bridge.html4.tmp && mv -f bridge.html4.tmp bridge.html4;  fi
--- all-man8 ---
#    format  man8/compat_sunos.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  compat_sunos.8 > compat_sunos.html8.tmp &&  mv -f compat_sunos.html8.tmp compat_sunos.html8;  else  groff -Tlatin1 -mdoc2html compat_sunos.8   > compat_sunos.html8.tmp && mv -f compat_sunos.html8.tmp compat_sunos.html8;  fi
--- all-man4 ---
--- bthidev.html4 ---
--- all-man8 ---
--- compat_ultrix.html8 ---
--- all-man4 ---
#    format  man4/bthidev.html4
--- all-man8 ---
#    format  man8/compat_ultrix.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  compat_ultrix.8 > compat_ultrix.html8.tmp &&  mv -f compat_ultrix.html8.tmp compat_ultrix.html8;  else  groff -Tlatin1 -mdoc2html compat_ultrix.8   > compat_ultrix.html8.tmp && mv -f compat_ultrix.html8.tmp compat_ultrix.html8;  fi
--- all-man4 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bthidev.4 > bthidev.html4.tmp &&  mv -f bthidev.html4.tmp bthidev.html4;  else  groff -Tlatin1 -mdoc2html bthidev.4   > bthidev.html4.tmp && mv -f bthidev.html4.tmp bthidev.html4;  fi
--- bthub.html4 ---
--- all-man8 ---
--- creds_msdos.html8 ---
--- all-man4 ---
#    format  man4/bthub.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bthub.4 > bthub.html4.tmp &&  mv -f bthub.html4.tmp bthub.html4;  else  groff -Tlatin1 -mdoc2html bthub.4   > bthub.html4.tmp && mv -f bthub.html4.tmp bthub.html4;  fi
--- all-man8 ---
#    format  man8/creds_msdos.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  creds_msdos.8 > creds_msdos.html8.tmp &&  mv -f creds_msdos.html8.tmp creds_msdos.html8;  else  groff -Tlatin1 -mdoc2html creds_msdos.8   > creds_msdos.html8.tmp && mv -f creds_msdos.html8.tmp creds_msdos.html8;  fi
--- all-man4 ---
--- btkbd.html4 ---
--- all-man8 ---
--- diskless.html8 ---
--- all-man4 ---
#    format  man4/btkbd.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  btkbd.4 > btkbd.html4.tmp &&  mv -f btkbd.html4.tmp btkbd.html4;  else  groff -Tlatin1 -mdoc2html btkbd.4   > btkbd.html4.tmp && mv -f btkbd.html4.tmp btkbd.html4;  fi
--- all-man8 ---
#    format  man8/diskless.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  diskless.8 > diskless.html8.tmp &&  mv -f diskless.html8.tmp diskless.html8;  else  groff -Tlatin1 -mdoc2html diskless.8   > diskless.html8.tmp && mv -f diskless.html8.tmp diskless.html8;  fi
--- all-man0 ---
../man4/man4.evbarm/intro.4
--- all-man4 ---
--- btmagic.html4 ---
#    format  man4/btmagic.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  btmagic.4 > btmagic.html4.tmp &&  mv -f btmagic.html4.tmp btmagic.html4;  else  groff -Tlatin1 -mdoc2html btmagic.4   > btmagic.html4.tmp && mv -f btmagic.html4.tmp btmagic.html4;  fi
--- all-man8 ---
--- hpcboot.html8 ---
#    format  man8/hpcboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hpcboot.8 > hpcboot.html8.tmp &&  mv -f hpcboot.html8.tmp hpcboot.html8;  else  groff -Tlatin1 -mdoc2html hpcboot.8   > hpcboot.html8.tmp && mv -f hpcboot.html8.tmp hpcboot.html8;  fi
--- all-man4 ---
--- btms.html4 ---
#    format  man4/btms.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  btms.4 > btms.html4.tmp &&  mv -f btms.html4.tmp btms.html4;  else  groff -Tlatin1 -mdoc2html btms.4   > btms.html4.tmp && mv -f btms.html4.tmp btms.html4;  fi
--- all-man8 ---
--- intro.html8 ---
#    format  man8/intro.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  intro.8 > intro.html8.tmp &&  mv -f intro.html8.tmp intro.html8;  else  groff -Tlatin1 -mdoc2html intro.8   > intro.html8.tmp && mv -f intro.html8.tmp intro.html8;  fi
--- all-man4 ---
--- btsco.html4 ---
#    format  man4/btsco.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  btsco.4 > btsco.html4.tmp &&  mv -f btsco.html4.tmp btsco.html4;  else  groff -Tlatin1 -mdoc2html btsco.4   > btsco.html4.tmp && mv -f btsco.html4.tmp btsco.html4;  fi
--- all-man8 ---
--- nis.html8 ---
#    format  man8/nis.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  nis.8 > nis.html8.tmp &&  mv -f nis.html8.tmp nis.html8;  else  groff -Tlatin1 -mdoc2html nis.8   > nis.html8.tmp && mv -f nis.html8.tmp nis.html8;  fi
--- all-man4 ---
--- btuart.html4 ---
#    format  man4/btuart.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  btuart.4 > btuart.html4.tmp &&  mv -f btuart.html4.tmp btuart.html4;  else  groff -Tlatin1 -mdoc2html btuart.4   > btuart.html4.tmp && mv -f btuart.html4.tmp btuart.html4;  fi
--- all-man8 ---
--- pam.html8 ---
#    format  man8/pam.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  pam.8 > pam.html8.tmp &&  mv -f pam.html8.tmp pam.html8;  else  groff -Tlatin1 -mdoc2html pam.8   > pam.html8.tmp && mv -f pam.html8.tmp pam.html8;  fi
--- all-man4 ---
--- bwfm.html4 ---
#    format  man4/bwfm.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bwfm.4 > bwfm.html4.tmp &&  mv -f bwfm.html4.tmp bwfm.html4;  else  groff -Tlatin1 -mdoc2html bwfm.4   > bwfm.html4.tmp && mv -f bwfm.html4.tmp bwfm.html4;  fi
--- all-man8 ---
--- rc.html8 ---
#    format  man8/rc.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  rc.8 > rc.html8.tmp &&  mv -f rc.html8.tmp rc.html8;  else  groff -Tlatin1 -mdoc2html rc.8   > rc.html8.tmp && mv -f rc.html8.tmp rc.html8;  fi
--- all-man4 ---
--- bwi.html4 ---
#    format  man4/bwi.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bwi.4 > bwi.html4.tmp &&  mv -f bwi.html4.tmp bwi.html4;  else  groff -Tlatin1 -mdoc2html bwi.4   > bwi.html4.tmp && mv -f bwi.html4.tmp bwi.html4;  fi
--- all-man8 ---
--- rc.subr.html8 ---
#    format  man8/rc.subr.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  rc.subr.8 > rc.subr.html8.tmp &&  mv -f rc.subr.html8.tmp rc.subr.html8;  else  groff -Tlatin1 -mdoc2html rc.subr.8   > rc.subr.html8.tmp && mv -f rc.subr.html8.tmp rc.subr.html8;  fi
--- all-man4 ---
--- cac.html4 ---
#    format  man4/cac.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cac.4 > cac.html4.tmp &&  mv -f cac.html4.tmp cac.html4;  else  groff -Tlatin1 -mdoc2html cac.4   > cac.html4.tmp && mv -f cac.html4.tmp cac.html4;  fi
--- all-man8 ---
--- rescue.html8 ---
#    format  man8/rescue.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  rescue.8 > rescue.html8.tmp &&  mv -f rescue.html8.tmp rescue.html8;  else  groff -Tlatin1 -mdoc2html rescue.8   > rescue.html8.tmp && mv -f rescue.html8.tmp rescue.html8;  fi
--- all-man4 ---
--- can.html4 ---
#    format  man4/can.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  can.4 > can.html4.tmp &&  mv -f can.html4.tmp can.html4;  else  groff -Tlatin1 -mdoc2html can.4   > can.html4.tmp && mv -f can.html4.tmp can.html4;  fi
--- all-man0 ---
../man4/man4.hp300/intro.4
--- all-man8 ---
--- sysinst.html8 ---
#    format  man8/sysinst.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  sysinst.8 > sysinst.html8.tmp &&  mv -f sysinst.html8.tmp sysinst.html8;  else  groff -Tlatin1 -mdoc2html sysinst.8   > sysinst.html8.tmp && mv -f sysinst.html8.tmp sysinst.html8;  fi
--- all-man4 ---
--- canloop.html4 ---
#    format  man4/canloop.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  canloop.4 > canloop.html4.tmp &&  mv -f canloop.html4.tmp canloop.html4;  else  groff -Tlatin1 -mdoc2html canloop.4   > canloop.html4.tmp && mv -f canloop.html4.tmp canloop.html4;  fi
--- all-man8 ---
--- veriexec.html8 ---
#    format  man8/veriexec.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  veriexec.8 > veriexec.html8.tmp &&  mv -f veriexec.html8.tmp veriexec.html8;  else  groff -Tlatin1 -mdoc2html veriexec.8   > veriexec.html8.tmp && mv -f veriexec.html8.tmp veriexec.html8;  fi
--- all-man4 ---
--- cardbus.html4 ---
#    format  man4/cardbus.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cardbus.4 > cardbus.html4.tmp &&  mv -f cardbus.html4.tmp cardbus.html4;  else  groff -Tlatin1 -mdoc2html cardbus.4   > cardbus.html4.tmp && mv -f cardbus.html4.tmp cardbus.html4;  fi
--- all-man8 ---
--- wizd.html8 ---
#    format  man8/wizd.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  wizd.8 > wizd.html8.tmp &&  mv -f wizd.html8.tmp wizd.html8;  else  groff -Tlatin1 -mdoc2html wizd.8   > wizd.html8.tmp && mv -f wizd.html8.tmp wizd.html8;  fi
--- all-man4 ---
--- carp.html4 ---
#    format  man4/carp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  carp.4 > carp.html4.tmp &&  mv -f carp.html4.tmp carp.html4;  else  groff -Tlatin1 -mdoc2html carp.4   > carp.html4.tmp && mv -f carp.html4.tmp carp.html4;  fi
--- all-man8 ---
--- all-man8.acorn32 ---
all ===> man8/man8.acorn32
--- all-man4 ---
--- cas.html4 ---
#    format  man4/cas.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cas.4 > cas.html4.tmp &&  mv -f cas.html4.tmp cas.html4;  else  groff -Tlatin1 -mdoc2html cas.4   > cas.html4.tmp && mv -f cas.html4.tmp cas.html4;  fi
--- all-man8 ---
--- boot32.html8 ---
--- all-man4 ---
--- ccd.html4 ---
--- all-man8 ---
#    format  man8.acorn32/boot32.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot32.8 > boot32.html8.tmp &&  mv -f boot32.html8.tmp boot32.html8;  else  groff -Tlatin1 -mdoc2html boot32.8   > boot32.html8.tmp && mv -f boot32.html8.tmp boot32.html8;  fi
--- all-man4 ---
#    format  man4/ccd.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ccd.4 > ccd.html4.tmp &&  mv -f ccd.html4.tmp ccd.html4;  else  groff -Tlatin1 -mdoc2html ccd.4   > ccd.html4.tmp && mv -f ccd.html4.tmp ccd.html4;  fi
--- all-man8 ---
--- nbfs.html8 ---
--- all-man4 ---
--- cd.html4 ---
--- all-man8 ---
#    format  man8.acorn32/nbfs.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  nbfs.8 > nbfs.html8.tmp &&  mv -f nbfs.html8.tmp nbfs.html8;  else  groff -Tlatin1 -mdoc2html nbfs.8   > nbfs.html8.tmp && mv -f nbfs.html8.tmp nbfs.html8;  fi
--- all-man4 ---
#    format  man4/cd.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cd.4 > cd.html4.tmp &&  mv -f cd.html4.tmp cd.html4;  else  groff -Tlatin1 -mdoc2html cd.4   > cd.html4.tmp && mv -f cd.html4.tmp cd.html4;  fi
--- all-man8 ---
--- all-man8.alpha ---
--- all-man4 ---
--- cec.html4 ---
--- all-man8 ---
all ===> man8/man8.alpha
--- all-man4 ---
#    format  man4/cec.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cec.4 > cec.html4.tmp &&  mv -f cec.html4.tmp cec.html4;  else  groff -Tlatin1 -mdoc2html cec.4   > cec.html4.tmp && mv -f cec.html4.tmp cec.html4;  fi
--- cgd.html4 ---
--- all-man8 ---
--- boot.html8 ---
--- all-man0 ---
../man4/man4.hpcsh/intro.4
--- all-man4 ---
#    format  man4/cgd.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cgd.4 > cgd.html4.tmp &&  mv -f cgd.html4.tmp cgd.html4;  else  groff -Tlatin1 -mdoc2html cgd.4   > cgd.html4.tmp && mv -f cgd.html4.tmp cgd.html4;  fi
--- all-man8 ---
#    format  man8.alpha/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- cfb.html4 ---
#    format  man4/cfb.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cfb.4 > cfb.html4.tmp &&  mv -f cfb.html4.tmp cfb.html4;  else  groff -Tlatin1 -mdoc2html cfb.4   > cfb.html4.tmp && mv -f cfb.html4.tmp cfb.html4;  fi
--- all-man8 ---
--- mkbootimage.html8 ---
#    format  man8.alpha/mkbootimage.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  mkbootimage.8 > mkbootimage.html8.tmp &&  mv -f mkbootimage.html8.tmp mkbootimage.html8;  else  groff -Tlatin1 -mdoc2html mkbootimage.8   > mkbootimage.html8.tmp && mv -f mkbootimage.html8.tmp mkbootimage.html8;  fi
--- all-man4 ---
--- ch.html4 ---
#    format  man4/ch.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ch.4 > ch.html4.tmp &&  mv -f ch.html4.tmp ch.html4;  else  groff -Tlatin1 -mdoc2html ch.4   > ch.html4.tmp && mv -f ch.html4.tmp ch.html4;  fi
--- all-man8 ---
--- setnetbootinfo.html8 ---
#    format  man8.alpha/setnetbootinfo.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  setnetbootinfo.8 > setnetbootinfo.html8.tmp &&  mv -f setnetbootinfo.html8.tmp setnetbootinfo.html8;  else  groff -Tlatin1 -mdoc2html setnetbootinfo.8   > setnetbootinfo.html8.tmp && mv -f setnetbootinfo.html8.tmp setnetbootinfo.html8;  fi
--- all-man4 ---
--- chipsfb.html4 ---
#    format  man4/chipsfb.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  chipsfb.4 > chipsfb.html4.tmp &&  mv -f chipsfb.html4.tmp chipsfb.html4;  else  groff -Tlatin1 -mdoc2html chipsfb.4   > chipsfb.html4.tmp && mv -f chipsfb.html4.tmp chipsfb.html4;  fi
--- all-man8 ---
--- all-man8.amiga ---
all ===> man8/man8.amiga
--- all-man4 ---
--- ciphy.html4 ---
#    format  man4/ciphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ciphy.4 > ciphy.html4.tmp &&  mv -f ciphy.html4.tmp ciphy.html4;  else  groff -Tlatin1 -mdoc2html ciphy.4   > ciphy.html4.tmp && mv -f ciphy.html4.tmp ciphy.html4;  fi
--- all-man8 ---
--- installboot.html8 ---
#    format  man8.amiga/installboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  installboot.8 > installboot.html8.tmp &&  mv -f installboot.html8.tmp installboot.html8;  else  groff -Tlatin1 -mdoc2html installboot.8   > installboot.html8.tmp && mv -f installboot.html8.tmp installboot.html8;  fi
--- all-man4 ---
--- ciss.html4 ---
#    format  man4/ciss.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ciss.4 > ciss.html4.tmp &&  mv -f ciss.html4.tmp ciss.html4;  else  groff -Tlatin1 -mdoc2html ciss.4   > ciss.html4.tmp && mv -f ciss.html4.tmp ciss.html4;  fi
--- all-man8 ---
--- binpatch.html8 ---
#    format  man8.amiga/binpatch.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  binpatch.8 > binpatch.html8.tmp &&  mv -f binpatch.html8.tmp binpatch.html8;  else  groff -Tlatin1 -mdoc2html binpatch.8   > binpatch.html8.tmp && mv -f binpatch.html8.tmp binpatch.html8;  fi
--- all-man4 ---
--- clcs.html4 ---
#    format  man4/clcs.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  clcs.4 > clcs.html4.tmp &&  mv -f clcs.html4.tmp clcs.html4;  else  groff -Tlatin1 -mdoc2html clcs.4   > clcs.html4.tmp && mv -f clcs.html4.tmp clcs.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.amiga/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- clct.html4 ---
#    format  man4/clct.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  clct.4 > clct.html4.tmp &&  mv -f clct.html4.tmp clct.html4;  else  groff -Tlatin1 -mdoc2html clct.4   > clct.html4.tmp && mv -f clct.html4.tmp clct.html4;  fi
--- all-man0 ---
../man4/man4.hppa/intro.4
--- all-man8 ---
--- all-man8.atari ---
all ===> man8/man8.atari
--- all-man4 ---
--- clockctl.html4 ---
#    format  man4/clockctl.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  clockctl.4 > clockctl.html4.tmp &&  mv -f clockctl.html4.tmp clockctl.html4;  else  groff -Tlatin1 -mdoc2html clockctl.4   > clockctl.html4.tmp && mv -f clockctl.html4.tmp clockctl.html4;  fi
--- all-man8 ---
--- ahdilabel.html8 ---
--- all-man4 ---
--- cmdide.html4 ---
--- all-man8 ---
#    format  man8.atari/ahdilabel.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  ahdilabel.8 > ahdilabel.html8.tmp &&  mv -f ahdilabel.html8.tmp ahdilabel.html8;  else  groff -Tlatin1 -mdoc2html ahdilabel.8   > ahdilabel.html8.tmp && mv -f ahdilabel.html8.tmp ahdilabel.html8;  fi
--- all-man4 ---
#    format  man4/cmdide.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cmdide.4 > cmdide.html4.tmp &&  mv -f cmdide.html4.tmp cmdide.html4;  else  groff -Tlatin1 -mdoc2html cmdide.4   > cmdide.html4.tmp && mv -f cmdide.html4.tmp cmdide.html4;  fi
--- cmpci.html4 ---
--- all-man8 ---
--- boot.html8 ---
--- all-man4 ---
#    format  man4/cmpci.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cmpci.4 > cmpci.html4.tmp &&  mv -f cmpci.html4.tmp cmpci.html4;  else  groff -Tlatin1 -mdoc2html cmpci.4   > cmpci.html4.tmp && mv -f cmpci.html4.tmp cmpci.html4;  fi
--- all-man8 ---
#    format  man8.atari/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- cms.html4 ---
--- all-man8 ---
--- bootpref.html8 ---
--- all-man4 ---
#    format  man4/cms.html4
--- all-man8 ---
#    format  man8.atari/bootpref.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  bootpref.8 > bootpref.html8.tmp &&  mv -f bootpref.html8.tmp bootpref.html8;  else  groff -Tlatin1 -mdoc2html bootpref.8   > bootpref.html8.tmp && mv -f bootpref.html8.tmp bootpref.html8;  fi
--- all-man4 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cms.4 > cms.html4.tmp &&  mv -f cms.html4.tmp cms.html4;  else  groff -Tlatin1 -mdoc2html cms.4   > cms.html4.tmp && mv -f cms.html4.tmp cms.html4;  fi
--- cnw.html4 ---
--- all-man8 ---
--- installboot.html8 ---
--- all-man4 ---
#    format  man4/cnw.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cnw.4 > cnw.html4.tmp &&  mv -f cnw.html4.tmp cnw.html4;  else  groff -Tlatin1 -mdoc2html cnw.4   > cnw.html4.tmp && mv -f cnw.html4.tmp cnw.html4;  fi
--- all-man8 ---
#    format  man8.atari/installboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  installboot.8 > installboot.html8.tmp &&  mv -f installboot.html8.tmp installboot.html8;  else  groff -Tlatin1 -mdoc2html installboot.8   > installboot.html8.tmp && mv -f installboot.html8.tmp installboot.html8;  fi
--- all-man4 ---
--- com.html4 ---
--- all-man8 ---
--- binpatch.html8 ---
--- all-man4 ---
#    format  man4/com.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  com.4 > com.html4.tmp &&  mv -f com.html4.tmp com.html4;  else  groff -Tlatin1 -mdoc2html com.4   > com.html4.tmp && mv -f com.html4.tmp com.html4;  fi
--- all-man8 ---
#    format  man8.atari/binpatch.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  binpatch.8 > binpatch.html8.tmp &&  mv -f binpatch.html8.tmp binpatch.html8;  else  groff -Tlatin1 -mdoc2html binpatch.8   > binpatch.html8.tmp && mv -f binpatch.html8.tmp binpatch.html8;  fi
--- all-man4 ---
--- coram.html4 ---
--- all-man8 ---
--- all-man8.cobalt ---
--- all-man4 ---
#    format  man4/coram.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  coram.4 > coram.html4.tmp &&  mv -f coram.html4.tmp coram.html4;  else  groff -Tlatin1 -mdoc2html coram.4   > coram.html4.tmp && mv -f coram.html4.tmp coram.html4;  fi
--- all-man8 ---
all ===> man8/man8.cobalt
--- all-man4 ---
--- crypto.html4 ---
--- all-man9 ---
--- accept_filter.html9 ---
--- all-man4 ---
#    format  man4/crypto.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  crypto.4 > crypto.html4.tmp &&  mv -f crypto.html4.tmp crypto.html4;  else  groff -Tlatin1 -mdoc2html crypto.4   > crypto.html4.tmp && mv -f crypto.html4.tmp crypto.html4;  fi
--- all-man9 ---
#    format  man9/accept_filter.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  accept_filter.9 > accept_filter.html9.tmp &&  mv -f accept_filter.html9.tmp accept_filter.html9;  else  groff -Tlatin1 -mdoc2html accept_filter.9   > accept_filter.html9.tmp && mv -f accept_filter.html9.tmp accept_filter.html9;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.cobalt/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- accf_data.html9 ---
#    format  man9/accf_data.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  accf_data.9 > accf_data.html9.tmp &&  mv -f accf_data.html9.tmp accf_data.html9;  else  groff -Tlatin1 -mdoc2html accf_data.9   > accf_data.html9.tmp && mv -f accf_data.html9.tmp accf_data.html9;  fi
--- all-man4 ---
--- cs80bus.html4 ---
#    format  man4/cs80bus.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cs80bus.4 > cs80bus.html4.tmp &&  mv -f cs80bus.html4.tmp cs80bus.html4;  else  groff -Tlatin1 -mdoc2html cs80bus.4   > cs80bus.html4.tmp && mv -f cs80bus.html4.tmp cs80bus.html4;  fi
--- all-man8 ---
--- all-man8.dreamcast ---
all ===> man8/man8.dreamcast
--- all-man9 ---
--- accf_http.html9 ---
#    format  man9/accf_http.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  accf_http.9 > accf_http.html9.tmp &&  mv -f accf_http.html9.tmp accf_http.html9;  else  groff -Tlatin1 -mdoc2html accf_http.9   > accf_http.html9.tmp && mv -f accf_http.html9.tmp accf_http.html9;  fi
--- all-man4 ---
--- cuda.html4 ---
#    format  man4/cuda.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cuda.4 > cuda.html4.tmp &&  mv -f cuda.html4.tmp cuda.html4;  else  groff -Tlatin1 -mdoc2html cuda.4   > cuda.html4.tmp && mv -f cuda.html4.tmp cuda.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.dreamcast/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- altq.html9 ---
--- all-man4 ---
--- cypide.html4 ---
--- all-man9 ---
#    format  man9/altq.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  altq.9 > altq.html9.tmp &&  mv -f altq.html9.tmp altq.html9;  else  groff -Tlatin1 -mdoc2html altq.9   > altq.html9.tmp && mv -f altq.html9.tmp altq.html9;  fi
--- all-man4 ---
#    format  man4/cypide.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cypide.4 > cypide.html4.tmp &&  mv -f cypide.html4.tmp cypide.html4;  else  groff -Tlatin1 -mdoc2html cypide.4   > cypide.html4.tmp && mv -f cypide.html4.tmp cypide.html4;  fi
--- all-man8 ---
--- all-man8.emips ---
all ===> man8/man8.emips
--- all-man4 ---
--- cxdtv.html4 ---
--- all-man9 ---
--- arp.html9 ---
--- all-man4 ---
#    format  man4/cxdtv.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cxdtv.4 > cxdtv.html4.tmp &&  mv -f cxdtv.html4.tmp cxdtv.html4;  else  groff -Tlatin1 -mdoc2html cxdtv.4   > cxdtv.html4.tmp && mv -f cxdtv.html4.tmp cxdtv.html4;  fi
--- all-man9 ---
#    format  man9/arp.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  arp.9 > arp.html9.tmp &&  mv -f arp.html9.tmp arp.html9;  else  groff -Tlatin1 -mdoc2html arp.9   > arp.html9.tmp && mv -f arp.html9.tmp arp.html9;  fi
--- all-man0 ---
../man4/man4.i386/intro.4
--- all-man8 ---
--- boot.html8 ---
#    format  man8.emips/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- ddb.html4 ---
#    format  man4/ddb.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ddb.4 > ddb.html4.tmp &&  mv -f ddb.html4.tmp ddb.html4;  else  groff -Tlatin1 -mdoc2html ddb.4   > ddb.html4.tmp && mv -f ddb.html4.tmp ddb.html4;  fi
--- all-man9 ---
--- audio.html9 ---
#    format  man9/audio.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  audio.9 > audio.html9.tmp &&  mv -f audio.html9.tmp audio.html9;  else  groff -Tlatin1 -mdoc2html audio.9   > audio.html9.tmp && mv -f audio.html9.tmp audio.html9;  fi
--- all-man8 ---
--- all-man8.evbarm ---
all ===> man8/man8.evbarm
--- all-man9 ---
--- autoconf.html9 ---
#    format  man9/autoconf.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  autoconf.9 > autoconf.html9.tmp &&  mv -f autoconf.html9.tmp autoconf.html9;  else  groff -Tlatin1 -mdoc2html autoconf.9   > autoconf.html9.tmp && mv -f autoconf.html9.tmp autoconf.html9;  fi
--- all-man4 ---
--- ddc.html4 ---
--- all-man8 ---
--- bootmini2440.html8 ---
--- all-man4 ---
#    format  man4/ddc.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ddc.4 > ddc.html4.tmp &&  mv -f ddc.html4.tmp ddc.html4;  else  groff -Tlatin1 -mdoc2html ddc.4   > ddc.html4.tmp && mv -f ddc.html4.tmp ddc.html4;  fi
--- all-man8 ---
#    format  man8.evbarm/bootmini2440.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  bootmini2440.8 > bootmini2440.html8.tmp &&  mv -f bootmini2440.html8.tmp bootmini2440.html8;  else  groff -Tlatin1 -mdoc2html bootmini2440.8   > bootmini2440.html8.tmp && mv -f bootmini2440.html8.tmp bootmini2440.html8;  fi
--- all-man9 ---
--- bcdtobin.html9 ---
--- all-man4 ---
--- de.html4 ---
--- all-man9 ---
#    format  man9/bcdtobin.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bcdtobin.9 > bcdtobin.html9.tmp &&  mv -f bcdtobin.html9.tmp bcdtobin.html9;  else  groff -Tlatin1 -mdoc2html bcdtobin.9   > bcdtobin.html9.tmp && mv -f bcdtobin.html9.tmp bcdtobin.html9;  fi
--- all-man4 ---
#    format  man4/de.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  de.4 > de.html4.tmp &&  mv -f de.html4.tmp de.html4;  else  groff -Tlatin1 -mdoc2html de.4   > de.html4.tmp && mv -f de.html4.tmp de.html4;  fi
--- all-man8 ---
--- all-man8.hp300 ---
all ===> man8/man8.hp300
--- all-man4 ---
--- dge.html4 ---
--- all-man9 ---
--- bcmp.html9 ---
--- all-man4 ---
#    format  man4/dge.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dge.4 > dge.html4.tmp &&  mv -f dge.html4.tmp dge.html4;  else  groff -Tlatin1 -mdoc2html dge.4   > dge.html4.tmp && mv -f dge.html4.tmp dge.html4;  fi
--- all-man9 ---
#    format  man9/bcmp.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bcmp.9 > bcmp.html9.tmp &&  mv -f bcmp.html9.tmp bcmp.html9;  else  groff -Tlatin1 -mdoc2html bcmp.9   > bcmp.html9.tmp && mv -f bcmp.html9.tmp bcmp.html9;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.hp300/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- bcopy.html9 ---
--- all-man4 ---
--- dk.html4 ---
--- all-man9 ---
#    format  man9/bcopy.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bcopy.9 > bcopy.html9.tmp &&  mv -f bcopy.html9.tmp bcopy.html9;  else  groff -Tlatin1 -mdoc2html bcopy.9   > bcopy.html9.tmp && mv -f bcopy.html9.tmp bcopy.html9;  fi
--- all-man4 ---
#    format  man4/dk.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dk.4 > dk.html4.tmp &&  mv -f dk.html4.tmp dk.html4;  else  groff -Tlatin1 -mdoc2html dk.4   > dk.html4.tmp && mv -f dk.html4.tmp dk.html4;  fi
--- all-man8 ---
--- format.html8 ---
#    format  man8.hp300/format.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  format.8 > format.html8.tmp &&  mv -f format.html8.tmp format.html8;  else  groff -Tlatin1 -mdoc2html format.8   > format.html8.tmp && mv -f format.html8.tmp format.html8;  fi
--- all-man4 ---
--- dm.html4 ---
--- all-man9 ---
--- bintime_add.html9 ---
--- all-man4 ---
#    format  man4/dm.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dm.4 > dm.html4.tmp &&  mv -f dm.html4.tmp dm.html4;  else  groff -Tlatin1 -mdoc2html dm.4   > dm.html4.tmp && mv -f dm.html4.tmp dm.html4;  fi
--- all-man9 ---
#    format  man9/bintime_add.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bintime_add.9 > bintime_add.html9.tmp &&  mv -f bintime_add.html9.tmp bintime_add.html9;  else  groff -Tlatin1 -mdoc2html bintime_add.9   > bintime_add.html9.tmp && mv -f bintime_add.html9.tmp bintime_add.html9;  fi
--- all-man8 ---
--- all-man8.hpcarm ---
all ===> man8/man8.hpcarm
--- all-man4 ---
--- dmoverio.html4 ---
--- all-man9 ---
--- bluetooth.html9 ---
--- all-man4 ---
#    format  man4/dmoverio.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dmoverio.4 > dmoverio.html4.tmp &&  mv -f dmoverio.html4.tmp dmoverio.html4;  else  groff -Tlatin1 -mdoc2html dmoverio.4   > dmoverio.html4.tmp && mv -f dmoverio.html4.tmp dmoverio.html4;  fi
--- all-man9 ---
#    format  man9/bluetooth.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bluetooth.9 > bluetooth.html9.tmp &&  mv -f bluetooth.html9.tmp bluetooth.html9;  else  groff -Tlatin1 -mdoc2html bluetooth.9   > bluetooth.html9.tmp && mv -f bluetooth.html9.tmp bluetooth.html9;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.hpcarm/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- dmphy.html4 ---
--- all-man9 ---
--- boothowto.html9 ---
--- all-man4 ---
#    format  man4/dmphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dmphy.4 > dmphy.html4.tmp &&  mv -f dmphy.html4.tmp dmphy.html4;  else  groff -Tlatin1 -mdoc2html dmphy.4   > dmphy.html4.tmp && mv -f dmphy.html4.tmp dmphy.html4;  fi
--- all-man9 ---
#    format  man9/boothowto.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  boothowto.9 > boothowto.html9.tmp &&  mv -f boothowto.html9.tmp boothowto.html9;  else  groff -Tlatin1 -mdoc2html boothowto.9   > boothowto.html9.tmp && mv -f boothowto.html9.tmp boothowto.html9;  fi
--- all-man8 ---
--- all-man8.hpcmips ---
--- all-man0 ---
../man4/man4.mac68k/intro.4
--- all-man8 ---
all ===> man8/man8.hpcmips
--- all-man4 ---
--- dpt.html4 ---
#    format  man4/dpt.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dpt.4 > dpt.html4.tmp &&  mv -f dpt.html4.tmp dpt.html4;  else  groff -Tlatin1 -mdoc2html dpt.4   > dpt.html4.tmp && mv -f dpt.html4.tmp dpt.html4;  fi
--- all-man9 ---
--- bpf.html9 ---
#    format  man9/bpf.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bpf.9 > bpf.html9.tmp &&  mv -f bpf.html9.tmp bpf.html9;  else  groff -Tlatin1 -mdoc2html bpf.9   > bpf.html9.tmp && mv -f bpf.html9.tmp bpf.html9;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.hpcmips/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- dpti.html4 ---
--- all-man9 ---
--- buffercache.html9 ---
--- all-man4 ---
#    format  man4/dpti.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dpti.4 > dpti.html4.tmp &&  mv -f dpti.html4.tmp dpti.html4;  else  groff -Tlatin1 -mdoc2html dpti.4   > dpti.html4.tmp && mv -f dpti.html4.tmp dpti.html4;  fi
--- all-man9 ---
#    format  man9/buffercache.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  buffercache.9 > buffercache.html9.tmp &&  mv -f buffercache.html9.tmp buffercache.html9;  else  groff -Tlatin1 -mdoc2html buffercache.9   > buffercache.html9.tmp && mv -f buffercache.html9.tmp buffercache.html9;  fi
--- all-man8 ---
--- pbsdboot.html8 ---
#    format  man8.hpcmips/pbsdboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  pbsdboot.8 > pbsdboot.html8.tmp &&  mv -f pbsdboot.html8.tmp pbsdboot.html8;  else  groff -Tlatin1 -mdoc2html pbsdboot.8   > pbsdboot.html8.tmp && mv -f pbsdboot.html8.tmp pbsdboot.html8;  fi
--- all-man4 ---
--- drm.html4 ---
#    format  man4/drm.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  drm.4 > drm.html4.tmp &&  mv -f drm.html4.tmp drm.html4;  else  groff -Tlatin1 -mdoc2html drm.4   > drm.html4.tmp && mv -f drm.html4.tmp drm.html4;  fi
--- all-man9 ---
--- bufferio.html9 ---
#    format  man9/bufferio.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bufferio.9 > bufferio.html9.tmp &&  mv -f bufferio.html9.tmp bufferio.html9;  else  groff -Tlatin1 -mdoc2html bufferio.9   > bufferio.html9.tmp && mv -f bufferio.html9.tmp bufferio.html9;  fi
--- all-man8 ---
--- all-man8.hpcsh ---
all ===> man8/man8.hpcsh
--- all-man4 ---
--- drum.html4 ---
#    format  man4/drum.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  drum.4 > drum.html4.tmp &&  mv -f drum.html4.tmp drum.html4;  else  groff -Tlatin1 -mdoc2html drum.4   > drum.html4.tmp && mv -f drum.html4.tmp drum.html4;  fi
--- all-man9 ---
--- bufq.html9 ---
#    format  man9/bufq.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bufq.9 > bufq.html9.tmp &&  mv -f bufq.html9.tmp bufq.html9;  else  groff -Tlatin1 -mdoc2html bufq.9   > bufq.html9.tmp && mv -f bufq.html9.tmp bufq.html9;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.hpcsh/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- drvctl.html4 ---
#    format  man4/drvctl.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  drvctl.4 > drvctl.html4.tmp &&  mv -f drvctl.html4.tmp drvctl.html4;  else  groff -Tlatin1 -mdoc2html drvctl.4   > drvctl.html4.tmp && mv -f drvctl.html4.tmp drvctl.html4;  fi
--- all-man9 ---
--- bus_dma.html9 ---
#    format  man9/bus_dma.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bus_dma.9 > bus_dma.html9.tmp &&  mv -f bus_dma.html9.tmp bus_dma.html9;  else  groff -Tlatin1 -mdoc2html bus_dma.9   > bus_dma.html9.tmp && mv -f bus_dma.html9.tmp bus_dma.html9;  fi
--- all-man8 ---
--- all-man8.hppa ---
all ===> man8/man8.hppa
--- all-man4 ---
--- dtv.html4 ---
#    format  man4/dtv.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dtv.4 > dtv.html4.tmp &&  mv -f dtv.html4.tmp dtv.html4;  else  groff -Tlatin1 -mdoc2html dtv.4   > dtv.html4.tmp && mv -f dtv.html4.tmp dtv.html4;  fi
--- all-man9 ---
--- bus_space.html9 ---
#    format  man9/bus_space.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bus_space.9 > bus_space.html9.tmp &&  mv -f bus_space.html9.tmp bus_space.html9;  else  groff -Tlatin1 -mdoc2html bus_space.9   > bus_space.html9.tmp && mv -f bus_space.html9.tmp bus_space.html9;  fi
--- all-man8 ---
--- boot.html8 ---
--- all-man4 ---
--- dtviic.html4 ---
--- all-man8 ---
#    format  man8.hppa/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
#    format  man4/dtviic.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dtviic.4 > dtviic.html4.tmp &&  mv -f dtviic.html4.tmp dtviic.html4;  else  groff -Tlatin1 -mdoc2html dtviic.4   > dtviic.html4.tmp && mv -f dtviic.html4.tmp dtviic.html4;  fi
--- all-man8 ---
--- mkboot.html8 ---
--- all-man4 ---
--- dwctwo.html4 ---
--- all-man8 ---
#    format  man8.hppa/mkboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  mkboot.8 > mkboot.html8.tmp &&  mv -f mkboot.html8.tmp mkboot.html8;  else  groff -Tlatin1 -mdoc2html mkboot.8   > mkboot.html8.tmp && mv -f mkboot.html8.tmp mkboot.html8;  fi
--- all-man4 ---
#    format  man4/dwctwo.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dwctwo.4 > dwctwo.html4.tmp &&  mv -f dwctwo.html4.tmp dwctwo.html4;  else  groff -Tlatin1 -mdoc2html dwctwo.4   > dwctwo.html4.tmp && mv -f dwctwo.html4.tmp dwctwo.html4;  fi
--- all-man9 ---
--- byteorder.html9 ---
--- all-man0 ---
../man4/man4.macppc/intro.4
--- all-man9 ---
#    format  man9/byteorder.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  byteorder.9 > byteorder.html9.tmp &&  mv -f byteorder.html9.tmp byteorder.html9;  else  groff -Tlatin1 -mdoc2html byteorder.9   > byteorder.html9.tmp && mv -f byteorder.html9.tmp byteorder.html9;  fi
--- all-man8 ---
--- all-man8.mac68k ---
--- all-man4 ---
--- eap.html4 ---
--- all-man8 ---
all ===> man8/man8.mac68k
--- all-man4 ---
#    format  man4/eap.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  eap.4 > eap.html4.tmp &&  mv -f eap.html4.tmp eap.html4;  else  groff -Tlatin1 -mdoc2html eap.4   > eap.html4.tmp && mv -f eap.html4.tmp eap.html4;  fi
--- all-man9 ---
--- bzero.html9 ---
#    format  man9/bzero.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  bzero.9 > bzero.html9.tmp &&  mv -f bzero.html9.tmp bzero.html9;  else  groff -Tlatin1 -mdoc2html bzero.9   > bzero.html9.tmp && mv -f bzero.html9.tmp bzero.html9;  fi
--- all-man8 ---
--- boot.html8 ---
--- all-man4 ---
--- ebus.html4 ---
--- all-man8 ---
#    format  man8.mac68k/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
#    format  man4/ebus.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ebus.4 > ebus.html4.tmp &&  mv -f ebus.html4.tmp ebus.html4;  else  groff -Tlatin1 -mdoc2html ebus.4   > ebus.html4.tmp && mv -f ebus.html4.tmp ebus.html4;  fi
--- all-man9 ---
--- callback.html9 ---
#    format  man9/callback.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  callback.9 > callback.html9.tmp &&  mv -f callback.html9.tmp callback.html9;  else  groff -Tlatin1 -mdoc2html callback.9   > callback.html9.tmp && mv -f callback.html9.tmp callback.html9;  fi
--- all-man4 ---
--- edc.html4 ---
--- all-man8 ---
--- all-man8.macppc ---
--- all-man4 ---
#    format  man4/edc.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  edc.4 > edc.html4.tmp &&  mv -f edc.html4.tmp edc.html4;  else  groff -Tlatin1 -mdoc2html edc.4   > edc.html4.tmp && mv -f edc.html4.tmp edc.html4;  fi
--- all-man8 ---
all ===> man8/man8.macppc
--- all-man9 ---
--- callout.html9 ---
#    format  man9/callout.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  callout.9 > callout.html9.tmp &&  mv -f callout.html9.tmp callout.html9;  else  groff -Tlatin1 -mdoc2html callout.9   > callout.html9.tmp && mv -f callout.html9.tmp callout.html9;  fi
--- all-man4 ---
--- elmc.html4 ---
--- all-man8 ---
--- boot.html8 ---
--- all-man4 ---
#    format  man4/elmc.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  elmc.4 > elmc.html4.tmp &&  mv -f elmc.html4.tmp elmc.html4;  else  groff -Tlatin1 -mdoc2html elmc.4   > elmc.html4.tmp && mv -f elmc.html4.tmp elmc.html4;  fi
--- all-man8 ---
#    format  man8.macppc/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- cardbus.html9 ---
#    format  man9/cardbus.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cardbus.9 > cardbus.html9.tmp &&  mv -f cardbus.html9.tmp cardbus.html9;  else  groff -Tlatin1 -mdoc2html cardbus.9   > cardbus.html9.tmp && mv -f cardbus.html9.tmp cardbus.html9;  fi
--- all-man4 ---
--- emuxki.html4 ---
#    format  man4/emuxki.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  emuxki.4 > emuxki.html4.tmp &&  mv -f emuxki.html4.tmp emuxki.html4;  else  groff -Tlatin1 -mdoc2html emuxki.4   > emuxki.html4.tmp && mv -f emuxki.html4.tmp emuxki.html4;  fi
--- all-man8 ---
--- ofwboot.html8 ---
#    format  man8.macppc/ofwboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  ofwboot.8 > ofwboot.html8.tmp &&  mv -f ofwboot.html8.tmp ofwboot.html8;  else  groff -Tlatin1 -mdoc2html ofwboot.8   > ofwboot.html8.tmp && mv -f ofwboot.html8.tmp ofwboot.html8;  fi
--- all-man9 ---
--- clock.html9 ---
#    format  man9/clock.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  clock.9 > clock.html9.tmp &&  mv -f clock.html9.tmp clock.html9;  else  groff -Tlatin1 -mdoc2html clock.9   > clock.html9.tmp && mv -f clock.html9.tmp clock.html9;  fi
--- all-man4 ---
--- ena.html4 ---
#    format  man4/ena.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ena.4 > ena.html4.tmp &&  mv -f ena.html4.tmp ena.html4;  else  groff -Tlatin1 -mdoc2html ena.4   > ena.html4.tmp && mv -f ena.html4.tmp ena.html4;  fi
--- all-man8 ---
--- all-man8.mvme68k ---
--- all-man9 ---
--- cnmagic.html9 ---
--- all-man8 ---
all ===> man8/man8.mvme68k
--- all-man9 ---
#    format  man9/cnmagic.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cnmagic.9 > cnmagic.html9.tmp &&  mv -f cnmagic.html9.tmp cnmagic.html9;  else  groff -Tlatin1 -mdoc2html cnmagic.9   > cnmagic.html9.tmp && mv -f cnmagic.html9.tmp cnmagic.html9;  fi
--- all-man4 ---
--- envsys.html4 ---
#    format  man4/envsys.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  envsys.4 > envsys.html4.tmp &&  mv -f envsys.html4.tmp envsys.html4;  else  groff -Tlatin1 -mdoc2html envsys.4   > envsys.html4.tmp && mv -f envsys.html4.tmp envsys.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.mvme68k/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- condvar.html9 ---
#    format  man9/condvar.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  condvar.9 > condvar.html9.tmp &&  mv -f condvar.html9.tmp condvar.html9;  else  groff -Tlatin1 -mdoc2html condvar.9   > condvar.html9.tmp && mv -f condvar.html9.tmp condvar.html9;  fi
--- all-man4 ---
--- ep.html4 ---
#    format  man4/ep.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ep.4 > ep.html4.tmp &&  mv -f ep.html4.tmp ep.html4;  else  groff -Tlatin1 -mdoc2html ep.4   > ep.html4.tmp && mv -f ep.html4.tmp ep.html4;  fi
--- all-man8 ---
--- installboot.html8 ---
#    format  man8.mvme68k/installboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  installboot.8 > installboot.html8.tmp &&  mv -f installboot.html8.tmp installboot.html8;  else  groff -Tlatin1 -mdoc2html installboot.8   > installboot.html8.tmp && mv -f installboot.html8.tmp installboot.html8;  fi
--- all-man9 ---
--- config.html9 ---
#    format  man9/config.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  config.9 > config.html9.tmp &&  mv -f config.html9.tmp config.html9;  else  groff -Tlatin1 -mdoc2html config.9   > config.html9.tmp && mv -f config.html9.tmp config.html9;  fi
--- all-man4 ---
--- esh.html4 ---
--- all-man0 ---
../man4/man4.mvme68k/intro.4
--- all-man4 ---
#    format  man4/esh.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  esh.4 > esh.html4.tmp &&  mv -f esh.html4.tmp esh.html4;  else  groff -Tlatin1 -mdoc2html esh.4   > esh.html4.tmp && mv -f esh.html4.tmp esh.html4;  fi
--- all-man8 ---
--- all-man8.next68k ---
all ===> man8/man8.next68k
--- all-man9 ---
--- cons.html9 ---
#    format  man9/cons.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cons.9 > cons.html9.tmp &&  mv -f cons.html9.tmp cons.html9;  else  groff -Tlatin1 -mdoc2html cons.9   > cons.html9.tmp && mv -f cons.html9.tmp cons.html9;  fi
--- all-man4 ---
--- esa.html4 ---
#    format  man4/esa.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  esa.4 > esa.html4.tmp &&  mv -f esa.html4.tmp esa.html4;  else  groff -Tlatin1 -mdoc2html esa.4   > esa.html4.tmp && mv -f esa.html4.tmp esa.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.next68k/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- copy.html9 ---
#    format  man9/copy.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  copy.9 > copy.html9.tmp &&  mv -f copy.html9.tmp copy.html9;  else  groff -Tlatin1 -mdoc2html copy.9   > copy.html9.tmp && mv -f copy.html9.tmp copy.html9;  fi
--- all-man4 ---
--- esiop.html4 ---
#    format  man4/esiop.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  esiop.4 > esiop.html4.tmp &&  mv -f esiop.html4.tmp esiop.html4;  else  groff -Tlatin1 -mdoc2html esiop.4   > esiop.html4.tmp && mv -f esiop.html4.tmp esiop.html4;  fi
--- all-man8 ---
--- all-man8.pmax ---
all ===> man8/man8.pmax
--- all-man9 ---
--- coredump_write.html9 ---
#    format  man9/coredump_write.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  coredump_write.9 > coredump_write.html9.tmp &&  mv -f coredump_write.html9.tmp coredump_write.html9;  else  groff -Tlatin1 -mdoc2html coredump_write.9   > coredump_write.html9.tmp && mv -f coredump_write.html9.tmp coredump_write.html9;  fi
--- all-man4 ---
--- esm.html4 ---
#    format  man4/esm.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  esm.4 > esm.html4.tmp &&  mv -f esm.html4.tmp esm.html4;  else  groff -Tlatin1 -mdoc2html esm.4   > esm.html4.tmp && mv -f esm.html4.tmp esm.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.pmax/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- cpu_configure.html9 ---
#    format  man9/cpu_configure.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_configure.9 > cpu_configure.html9.tmp &&  mv -f cpu_configure.html9.tmp cpu_configure.html9;  else  groff -Tlatin1 -mdoc2html cpu_configure.9   > cpu_configure.html9.tmp && mv -f cpu_configure.html9.tmp cpu_configure.html9;  fi
--- all-man4 ---
--- eso.html4 ---
#    format  man4/eso.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  eso.4 > eso.html4.tmp &&  mv -f eso.html4.tmp eso.html4;  else  groff -Tlatin1 -mdoc2html eso.4   > eso.html4.tmp && mv -f eso.html4.tmp eso.html4;  fi
--- all-man8 ---
--- all-man8.prep ---
--- all-man9 ---
--- cpu_coredump.html9 ---
--- all-man8 ---
all ===> man8/man8.prep
--- all-man9 ---
#    format  man9/cpu_coredump.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_coredump.9 > cpu_coredump.html9.tmp &&  mv -f cpu_coredump.html9.tmp cpu_coredump.html9;  else  groff -Tlatin1 -mdoc2html cpu_coredump.9   > cpu_coredump.html9.tmp && mv -f cpu_coredump.html9.tmp cpu_coredump.html9;  fi
--- all-man4 ---
--- et.html4 ---
#    format  man4/et.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  et.4 > et.html4.tmp &&  mv -f et.html4.tmp et.html4;  else  groff -Tlatin1 -mdoc2html et.4   > et.html4.tmp && mv -f et.html4.tmp et.html4;  fi
--- all-man9 ---
--- cpu_dumpconf.html9 ---
--- all-man8 ---
--- boot.html8 ---
#    format  man8.prep/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
#    format  man9/cpu_dumpconf.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_dumpconf.9 > cpu_dumpconf.html9.tmp &&  mv -f cpu_dumpconf.html9.tmp cpu_dumpconf.html9;  else  groff -Tlatin1 -mdoc2html cpu_dumpconf.9   > cpu_dumpconf.html9.tmp && mv -f cpu_dumpconf.html9.tmp cpu_dumpconf.html9;  fi
--- all-man4 ---
--- etphy.html4 ---
#    format  man4/etphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  etphy.4 > etphy.html4.tmp &&  mv -f etphy.html4.tmp etphy.html4;  else  groff -Tlatin1 -mdoc2html etphy.4   > etphy.html4.tmp && mv -f etphy.html4.tmp etphy.html4;  fi
--- all-man0 ---
../man4/man4.pmax/intro.4
--- all-man8 ---
--- mkbootimage.html8 ---
--- all-man9 ---
--- cpu_lwp_fork.html9 ---
--- all-man8 ---
#    format  man8.prep/mkbootimage.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  mkbootimage.8 > mkbootimage.html8.tmp &&  mv -f mkbootimage.html8.tmp mkbootimage.html8;  else  groff -Tlatin1 -mdoc2html mkbootimage.8   > mkbootimage.html8.tmp && mv -f mkbootimage.html8.tmp mkbootimage.html8;  fi
--- all-man9 ---
#    format  man9/cpu_lwp_fork.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_lwp_fork.9 > cpu_lwp_fork.html9.tmp &&  mv -f cpu_lwp_fork.html9.tmp cpu_lwp_fork.html9;  else  groff -Tlatin1 -mdoc2html cpu_lwp_fork.9   > cpu_lwp_fork.html9.tmp && mv -f cpu_lwp_fork.html9.tmp cpu_lwp_fork.html9;  fi
--- all-man4 ---
--- exphy.html4 ---
#    format  man4/exphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  exphy.4 > exphy.html4.tmp &&  mv -f exphy.html4.tmp exphy.html4;  else  groff -Tlatin1 -mdoc2html exphy.4   > exphy.html4.tmp && mv -f exphy.html4.tmp exphy.html4;  fi
--- all-man9 ---
--- cpu_idle.html9 ---
--- all-man8 ---
--- all-man8.sandpoint ---
--- all-man9 ---
#    format  man9/cpu_idle.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_idle.9 > cpu_idle.html9.tmp &&  mv -f cpu_idle.html9.tmp cpu_idle.html9;  else  groff -Tlatin1 -mdoc2html cpu_idle.9   > cpu_idle.html9.tmp && mv -f cpu_idle.html9.tmp cpu_idle.html9;  fi
--- all-man8 ---
all ===> man8/man8.sandpoint
--- all-man4 ---
--- fd.html4 ---
#    format  man4/fd.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fd.4 > fd.html4.tmp &&  mv -f fd.html4.tmp fd.html4;  else  groff -Tlatin1 -mdoc2html fd.4   > fd.html4.tmp && mv -f fd.html4.tmp fd.html4;  fi
--- all-man9 ---
--- cpu_initclocks.html9 ---
--- all-man8 ---
--- altboot.html8 ---
--- all-man9 ---
#    format  man9/cpu_initclocks.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_initclocks.9 > cpu_initclocks.html9.tmp &&  mv -f cpu_initclocks.html9.tmp cpu_initclocks.html9;  else  groff -Tlatin1 -mdoc2html cpu_initclocks.9   > cpu_initclocks.html9.tmp && mv -f cpu_initclocks.html9.tmp cpu_initclocks.html9;  fi
--- all-man4 ---
--- filemon.html4 ---
--- all-man8 ---
#    format  man8.sandpoint/altboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  altboot.8 > altboot.html8.tmp &&  mv -f altboot.html8.tmp altboot.html8;  else  groff -Tlatin1 -mdoc2html altboot.8   > altboot.html8.tmp && mv -f altboot.html8.tmp altboot.html8;  fi
--- all-man4 ---
#    format  man4/filemon.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  filemon.4 > filemon.html4.tmp &&  mv -f filemon.html4.tmp filemon.html4;  else  groff -Tlatin1 -mdoc2html filemon.4   > filemon.html4.tmp && mv -f filemon.html4.tmp filemon.html4;  fi
--- all-man9 ---
--- cpu_need_resched.html9 ---
#    format  man9/cpu_need_resched.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_need_resched.9 > cpu_need_resched.html9.tmp &&  mv -f cpu_need_resched.html9.tmp cpu_need_resched.html9;  else  groff -Tlatin1 -mdoc2html cpu_need_resched.9   > cpu_need_resched.html9.tmp && mv -f cpu_need_resched.html9.tmp cpu_need_resched.html9;  fi
--- all-man4 ---
--- finsio.html4 ---
--- all-man8 ---
--- all-man8.sgimips ---
--- all-man4 ---
#    format  man4/finsio.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  finsio.4 > finsio.html4.tmp &&  mv -f finsio.html4.tmp finsio.html4;  else  groff -Tlatin1 -mdoc2html finsio.4   > finsio.html4.tmp && mv -f finsio.html4.tmp finsio.html4;  fi
--- all-man8 ---
all ===> man8/man8.sgimips
--- all-man9 ---
--- cpu_number.html9 ---
#    format  man9/cpu_number.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_number.9 > cpu_number.html9.tmp &&  mv -f cpu_number.html9.tmp cpu_number.html9;  else  groff -Tlatin1 -mdoc2html cpu_number.9   > cpu_number.html9.tmp && mv -f cpu_number.html9.tmp cpu_number.html9;  fi
--- all-man4 ---
--- flash.html4 ---
--- all-man8 ---
--- boot.html8 ---
--- all-man4 ---
#    format  man4/flash.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  flash.4 > flash.html4.tmp &&  mv -f flash.html4.tmp flash.html4;  else  groff -Tlatin1 -mdoc2html flash.4   > flash.html4.tmp && mv -f flash.html4.tmp flash.html4;  fi
--- all-man8 ---
#    format  man8.sgimips/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- cpu_reboot.html9 ---
#    format  man9/cpu_reboot.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_reboot.9 > cpu_reboot.html9.tmp &&  mv -f cpu_reboot.html9.tmp cpu_reboot.html9;  else  groff -Tlatin1 -mdoc2html cpu_reboot.9   > cpu_reboot.html9.tmp && mv -f cpu_reboot.html9.tmp cpu_reboot.html9;  fi
--- all-man4 ---
--- fpa.html4 ---
--- all-man8 ---
--- sgivol.html8 ---
--- all-man4 ---
#    format  man4/fpa.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fpa.4 > fpa.html4.tmp &&  mv -f fpa.html4.tmp fpa.html4;  else  groff -Tlatin1 -mdoc2html fpa.4   > fpa.html4.tmp && mv -f fpa.html4.tmp fpa.html4;  fi
--- all-man8 ---
#    format  man8.sgimips/sgivol.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  sgivol.8 > sgivol.html8.tmp &&  mv -f sgivol.html8.tmp sgivol.html8;  else  groff -Tlatin1 -mdoc2html sgivol.8   > sgivol.html8.tmp && mv -f sgivol.html8.tmp sgivol.html8;  fi
--- all-man9 ---
--- cpu_rootconf.html9 ---
#    format  man9/cpu_rootconf.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_rootconf.9 > cpu_rootconf.html9.tmp &&  mv -f cpu_rootconf.html9.tmp cpu_rootconf.html9;  else  groff -Tlatin1 -mdoc2html cpu_rootconf.9   > cpu_rootconf.html9.tmp && mv -f cpu_rootconf.html9.tmp cpu_rootconf.html9;  fi
--- all-man4 ---
--- fms.html4 ---
--- all-man8 ---
--- all-man8.sparc ---
--- all-man4 ---
#    format  man4/fms.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fms.4 > fms.html4.tmp &&  mv -f fms.html4.tmp fms.html4;  else  groff -Tlatin1 -mdoc2html fms.4   > fms.html4.tmp && mv -f fms.html4.tmp fms.html4;  fi
--- all-man8 ---
all ===> man8/man8.sparc
--- all-man9 ---
--- cpu_startup.html9 ---
#    format  man9/cpu_startup.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_startup.9 > cpu_startup.html9.tmp &&  mv -f cpu_startup.html9.tmp cpu_startup.html9;  else  groff -Tlatin1 -mdoc2html cpu_startup.9   > cpu_startup.html9.tmp && mv -f cpu_startup.html9.tmp cpu_startup.html9;  fi
--- all-man4 ---
--- fss.html4 ---
#    format  man4/fss.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fss.4 > fss.html4.tmp &&  mv -f fss.html4.tmp fss.html4;  else  groff -Tlatin1 -mdoc2html fss.4   > fss.html4.tmp && mv -f fss.html4.tmp fss.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.sparc/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man0 ---
../man4/man4.evbppc/intro_pmppc.4
--- all-man9 ---
--- cpu_switchto.html9 ---
#    format  man9/cpu_switchto.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpu_switchto.9 > cpu_switchto.html9.tmp &&  mv -f cpu_switchto.html9.tmp cpu_switchto.html9;  else  groff -Tlatin1 -mdoc2html cpu_switchto.9   > cpu_switchto.html9.tmp && mv -f cpu_switchto.html9.tmp cpu_switchto.html9;  fi
--- all-man4 ---
--- fujbp.html4 ---
#    format  man4/fujbp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fujbp.4 > fujbp.html4.tmp &&  mv -f fujbp.html4.tmp fujbp.html4;  else  groff -Tlatin1 -mdoc2html fujbp.4   > fujbp.html4.tmp && mv -f fujbp.html4.tmp fujbp.html4;  fi
--- all-man8 ---
--- binstall.html8 ---
#    format  man8.sparc/binstall.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  binstall.8 > binstall.html8.tmp &&  mv -f binstall.html8.tmp binstall.html8;  else  groff -Tlatin1 -mdoc2html binstall.8   > binstall.html8.tmp && mv -f binstall.html8.tmp binstall.html8;  fi
--- all-man9 ---
--- cpufreq.html9 ---
#    format  man9/cpufreq.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  cpufreq.9 > cpufreq.html9.tmp &&  mv -f cpufreq.html9.tmp cpufreq.html9;  else  groff -Tlatin1 -mdoc2html cpufreq.9   > cpufreq.html9.tmp && mv -f cpufreq.html9.tmp cpufreq.html9;  fi
--- all-man4 ---
--- full.html4 ---
#    format  man4/full.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  full.4 > full.html4.tmp &&  mv -f full.html4.tmp full.html4;  else  groff -Tlatin1 -mdoc2html full.4   > full.html4.tmp && mv -f full.html4.tmp full.html4;  fi
--- all-man8 ---
--- all-man8.sparc64 ---
all ===> man8/man8.sparc64
--- all-man9 ---
--- csf.html9 ---
#    format  man9/csf.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  csf.9 > csf.html9.tmp &&  mv -f csf.html9.tmp csf.html9;  else  groff -Tlatin1 -mdoc2html csf.9   > csf.html9.tmp && mv -f csf.html9.tmp csf.html9;  fi
--- all-man4 ---
--- fxp.html4 ---
#    format  man4/fxp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fxp.4 > fxp.html4.tmp &&  mv -f fxp.html4.tmp fxp.html4;  else  groff -Tlatin1 -mdoc2html fxp.4   > fxp.html4.tmp && mv -f fxp.html4.tmp fxp.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.sparc64/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- ctod.html9 ---
#    format  man9/ctod.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ctod.9 > ctod.html9.tmp &&  mv -f ctod.html9.tmp ctod.html9;  else  groff -Tlatin1 -mdoc2html ctod.9   > ctod.html9.tmp && mv -f ctod.html9.tmp ctod.html9;  fi
--- all-man4 ---
--- gcscaudio.html4 ---
#    format  man4/gcscaudio.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gcscaudio.4 > gcscaudio.html4.tmp &&  mv -f gcscaudio.html4.tmp gcscaudio.html4;  else  groff -Tlatin1 -mdoc2html gcscaudio.4   > gcscaudio.html4.tmp && mv -f gcscaudio.html4.tmp gcscaudio.html4;  fi
--- all-man8 ---
--- all-man8.sun2 ---
--- all-man9 ---
--- curproc.html9 ---
--- all-man8 ---
all ===> man8/man8.sun2
--- all-man9 ---
#    format  man9/curproc.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  curproc.9 > curproc.html9.tmp &&  mv -f curproc.html9.tmp curproc.html9;  else  groff -Tlatin1 -mdoc2html curproc.9   > curproc.html9.tmp && mv -f curproc.html9.tmp curproc.html9;  fi
--- all-man4 ---
--- gem.html4 ---
#    format  man4/gem.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gem.4 > gem.html4.tmp &&  mv -f gem.html4.tmp gem.html4;  else  groff -Tlatin1 -mdoc2html gem.4   > gem.html4.tmp && mv -f gem.html4.tmp gem.html4;  fi
--- all-man9 ---
--- delay.html9 ---
--- all-man8 ---
--- boot.html8 ---
--- all-man9 ---
#    format  man9/delay.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  delay.9 > delay.html9.tmp &&  mv -f delay.html9.tmp delay.html9;  else  groff -Tlatin1 -mdoc2html delay.9   > delay.html9.tmp && mv -f delay.html9.tmp delay.html9;  fi
--- all-man4 ---
--- genfb.html4 ---
--- all-man8 ---
#    format  man8.sun2/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
#    format  man4/genfb.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  genfb.4 > genfb.html4.tmp &&  mv -f genfb.html4.tmp genfb.html4;  else  groff -Tlatin1 -mdoc2html genfb.4   > genfb.html4.tmp && mv -f genfb.html4.tmp genfb.html4;  fi
--- all-man9 ---
--- devsw_attach.html9 ---
#    format  man9/devsw_attach.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  devsw_attach.9 > devsw_attach.html9.tmp &&  mv -f devsw_attach.html9.tmp devsw_attach.html9;  else  groff -Tlatin1 -mdoc2html devsw_attach.9   > devsw_attach.html9.tmp && mv -f devsw_attach.html9.tmp devsw_attach.html9;  fi
--- all-man4 ---
--- gentbi.html4 ---
--- all-man8 ---
--- all-man8.sun3 ---
--- all-man4 ---
#    format  man4/gentbi.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gentbi.4 > gentbi.html4.tmp &&  mv -f gentbi.html4.tmp gentbi.html4;  else  groff -Tlatin1 -mdoc2html gentbi.4   > gentbi.html4.tmp && mv -f gentbi.html4.tmp gentbi.html4;  fi
--- all-man8 ---
all ===> man8/man8.sun3
--- all-man9 ---
--- disk.html9 ---
#    format  man9/disk.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  disk.9 > disk.html9.tmp &&  mv -f disk.html9.tmp disk.html9;  else  groff -Tlatin1 -mdoc2html disk.9   > disk.html9.tmp && mv -f disk.html9.tmp disk.html9;  fi
--- all-man4 ---
--- geodeide.html4 ---
#    format  man4/geodeide.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  geodeide.4 > geodeide.html4.tmp &&  mv -f geodeide.html4.tmp geodeide.html4;  else  groff -Tlatin1 -mdoc2html geodeide.4   > geodeide.html4.tmp && mv -f geodeide.html4.tmp geodeide.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.sun3/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man0 ---
../man4/man4.sgimips/intro.4
--- all-man9 ---
--- ddc.html9 ---
--- all-man4 ---
--- glxtphy.html4 ---
--- all-man9 ---
#    format  man9/ddc.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ddc.9 > ddc.html9.tmp &&  mv -f ddc.html9.tmp ddc.html9;  else  groff -Tlatin1 -mdoc2html ddc.9   > ddc.html9.tmp && mv -f ddc.html9.tmp ddc.html9;  fi
--- all-man4 ---
#    format  man4/glxtphy.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  glxtphy.4 > glxtphy.html4.tmp &&  mv -f glxtphy.html4.tmp glxtphy.html4;  else  groff -Tlatin1 -mdoc2html glxtphy.4   > glxtphy.html4.tmp && mv -f glxtphy.html4.tmp glxtphy.html4;  fi
--- all-man8 ---
--- all-man8.vax ---
all ===> man8/man8.vax
--- all-man9 ---
--- disklabel.html9 ---
--- all-man4 ---
--- gpib.html4 ---
--- all-man9 ---
#    format  man9/disklabel.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  disklabel.9 > disklabel.html9.tmp &&  mv -f disklabel.html9.tmp disklabel.html9;  else  groff -Tlatin1 -mdoc2html disklabel.9   > disklabel.html9.tmp && mv -f disklabel.html9.tmp disklabel.html9;  fi
--- all-man4 ---
#    format  man4/gpib.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpib.4 > gpib.html4.tmp &&  mv -f gpib.html4.tmp gpib.html4;  else  groff -Tlatin1 -mdoc2html gpib.4   > gpib.html4.tmp && mv -f gpib.html4.tmp gpib.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.vax/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- gpio.html4 ---
--- all-man9 ---
--- dksubr.html9 ---
--- all-man4 ---
#    format  man4/gpio.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpio.4 > gpio.html4.tmp &&  mv -f gpio.html4.tmp gpio.html4;  else  groff -Tlatin1 -mdoc2html gpio.4   > gpio.html4.tmp && mv -f gpio.html4.tmp gpio.html4;  fi
--- all-man9 ---
#    format  man9/dksubr.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dksubr.9 > dksubr.html9.tmp &&  mv -f dksubr.html9.tmp dksubr.html9;  else  groff -Tlatin1 -mdoc2html dksubr.9   > dksubr.html9.tmp && mv -f dksubr.html9.tmp dksubr.html9;  fi
--- all-man8 ---
--- crash.html8 ---
#    format  man8.vax/crash.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  crash.8 > crash.html8.tmp &&  mv -f crash.html8.tmp crash.html8;  else  groff -Tlatin1 -mdoc2html crash.8   > crash.html8.tmp && mv -f crash.html8.tmp crash.html8;  fi
--- all-man4 ---
--- gpioirq.html4 ---
#    format  man4/gpioirq.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpioirq.4 > gpioirq.html4.tmp &&  mv -f gpioirq.html4.tmp gpioirq.html4;  else  groff -Tlatin1 -mdoc2html gpioirq.4   > gpioirq.html4.tmp && mv -f gpioirq.html4.tmp gpioirq.html4;  fi
--- all-man9 ---
--- dofileread.html9 ---
#    format  man9/dofileread.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dofileread.9 > dofileread.html9.tmp &&  mv -f dofileread.html9.tmp dofileread.html9;  else  groff -Tlatin1 -mdoc2html dofileread.9   > dofileread.html9.tmp && mv -f dofileread.html9.tmp dofileread.html9;  fi
--- all-man8 ---
--- drtest.html8 ---
#    format  man8.vax/drtest.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  drtest.8 > drtest.html8.tmp &&  mv -f drtest.html8.tmp drtest.html8;  else  groff -Tlatin1 -mdoc2html drtest.8   > drtest.html8.tmp && mv -f drtest.html8.tmp drtest.html8;  fi
--- all-man4 ---
--- gpiolock.html4 ---
#    format  man4/gpiolock.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpiolock.4 > gpiolock.html4.tmp &&  mv -f gpiolock.html4.tmp gpiolock.html4;  else  groff -Tlatin1 -mdoc2html gpiolock.4   > gpiolock.html4.tmp && mv -f gpiolock.html4.tmp gpiolock.html4;  fi
--- all-man9 ---
--- dopowerhooks.html9 ---
#    format  man9/dopowerhooks.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  dopowerhooks.9 > dopowerhooks.html9.tmp &&  mv -f dopowerhooks.html9.tmp dopowerhooks.html9;  else  groff -Tlatin1 -mdoc2html dopowerhooks.9   > dopowerhooks.html9.tmp && mv -f dopowerhooks.html9.tmp dopowerhooks.html9;  fi
--- all-man8 ---
--- format.html8 ---
#    format  man8.vax/format.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  format.8 > format.html8.tmp &&  mv -f format.html8.tmp format.html8;  else  groff -Tlatin1 -mdoc2html format.8   > format.html8.tmp && mv -f format.html8.tmp format.html8;  fi
--- all-man4 ---
--- gpiopps.html4 ---
#    format  man4/gpiopps.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpiopps.4 > gpiopps.html4.tmp &&  mv -f gpiopps.html4.tmp gpiopps.html4;  else  groff -Tlatin1 -mdoc2html gpiopps.4   > gpiopps.html4.tmp && mv -f gpiopps.html4.tmp gpiopps.html4;  fi
--- all-man9 ---
--- do_setresuid.html9 ---
#    format  man9/do_setresuid.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  do_setresuid.9 > do_setresuid.html9.tmp &&  mv -f do_setresuid.html9.tmp do_setresuid.html9;  else  groff -Tlatin1 -mdoc2html do_setresuid.9   > do_setresuid.html9.tmp && mv -f do_setresuid.html9.tmp do_setresuid.html9;  fi
--- all-man8 ---
--- all-man8.x68k ---
all ===> man8/man8.x68k
--- all-man4 ---
--- gpiopwm.html4 ---
#    format  man4/gpiopwm.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpiopwm.4 > gpiopwm.html4.tmp &&  mv -f gpiopwm.html4.tmp gpiopwm.html4;  else  groff -Tlatin1 -mdoc2html gpiopwm.4   > gpiopwm.html4.tmp && mv -f gpiopwm.html4.tmp gpiopwm.html4;  fi
--- all-man9 ---
--- doshutdownhooks.html9 ---
--- all-man0 ---
../man4/man4.sparc/intro.4
--- all-man9 ---
#    format  man9/doshutdownhooks.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  doshutdownhooks.9 > doshutdownhooks.html9.tmp &&  mv -f doshutdownhooks.html9.tmp doshutdownhooks.html9;  else  groff -Tlatin1 -mdoc2html doshutdownhooks.9   > doshutdownhooks.html9.tmp && mv -f doshutdownhooks.html9.tmp doshutdownhooks.html9;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.x68k/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man4 ---
--- gpiosim.html4 ---
#    format  man4/gpiosim.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gpiosim.4 > gpiosim.html4.tmp &&  mv -f gpiosim.html4.tmp gpiosim.html4;  else  groff -Tlatin1 -mdoc2html gpiosim.4   > gpiosim.html4.tmp && mv -f gpiosim.html4.tmp gpiosim.html4;  fi
--- all-man9 ---
--- driver.html9 ---
#    format  man9/driver.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  driver.9 > driver.html9.tmp &&  mv -f driver.html9.tmp driver.html9;  else  groff -Tlatin1 -mdoc2html driver.9   > driver.html9.tmp && mv -f driver.html9.tmp driver.html9;  fi
--- all-man8 ---
--- loadbsd.html8 ---
--- all-man4 ---
--- gre.html4 ---
#    format  man4/gre.html4
--- all-man8 ---
#    format  man8.x68k/loadbsd.html8
--- all-man4 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gre.4 > gre.html4.tmp &&  mv -f gre.html4.tmp gre.html4;  else  groff -Tlatin1 -mdoc2html gre.4   > gre.html4.tmp && mv -f gre.html4.tmp gre.html4;  fi
--- all-man8 ---
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  loadbsd.8 > loadbsd.html8.tmp &&  mv -f loadbsd.html8.tmp loadbsd.html8;  else  groff -Tlatin1 -mdoc2html loadbsd.8   > loadbsd.html8.tmp && mv -f loadbsd.html8.tmp loadbsd.html8;  fi
--- all-man9 ---
--- edid.html9 ---
#    format  man9/edid.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  edid.9 > edid.html9.tmp &&  mv -f edid.html9.tmp edid.html9;  else  groff -Tlatin1 -mdoc2html edid.9   > edid.html9.tmp && mv -f edid.html9.tmp edid.html9;  fi
--- all-man8 ---
--- newdisk.html8 ---
--- all-man4 ---
--- gphyter.html4 ---
--- all-man8 ---
#    format  man8.x68k/newdisk.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  newdisk.8 > newdisk.html8.tmp &&  mv -f newdisk.html8.tmp newdisk.html8;  else  groff -Tlatin1 -mdoc2html newdisk.8   > newdisk.html8.tmp && mv -f newdisk.html8.tmp newdisk.html8;  fi
--- all-man4 ---
#    format  man4/gphyter.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gphyter.4 > gphyter.html4.tmp &&  mv -f gphyter.html4.tmp gphyter.html4;  else  groff -Tlatin1 -mdoc2html gphyter.4   > gphyter.html4.tmp && mv -f gphyter.html4.tmp gphyter.html4;  fi
--- all-man9 ---
--- errno.html9 ---
#    format  man9/errno.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  errno.9 > errno.html9.tmp &&  mv -f errno.html9.tmp errno.html9;  else  groff -Tlatin1 -mdoc2html errno.9   > errno.html9.tmp && mv -f errno.html9.tmp errno.html9;  fi
--- all-man4 ---
--- gsip.html4 ---
--- all-man8 ---
--- all-man8.x86 ---
--- all-man4 ---
#    format  man4/gsip.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  gsip.4 > gsip.html4.tmp &&  mv -f gsip.html4.tmp gsip.html4;  else  groff -Tlatin1 -mdoc2html gsip.4   > gsip.html4.tmp && mv -f gsip.html4.tmp gsip.html4;  fi
--- all-man8 ---
all ===> man8/man8.x86
--- all-man9 ---
--- ethersubr.html9 ---
#    format  man9/ethersubr.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ethersubr.9 > ethersubr.html9.tmp &&  mv -f ethersubr.html9.tmp ethersubr.html9;  else  groff -Tlatin1 -mdoc2html ethersubr.9   > ethersubr.html9.tmp && mv -f ethersubr.html9.tmp ethersubr.html9;  fi
--- all-man4 ---
--- hdaudio.html4 ---
#    format  man4/hdaudio.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hdaudio.4 > hdaudio.html4.tmp &&  mv -f hdaudio.html4.tmp hdaudio.html4;  else  groff -Tlatin1 -mdoc2html hdaudio.4   > hdaudio.html4.tmp && mv -f hdaudio.html4.tmp hdaudio.html4;  fi
--- all-man8 ---
--- boot.html8 ---
#    format  man8.x86/boot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot.8 > boot.html8.tmp &&  mv -f boot.html8.tmp boot.html8;  else  groff -Tlatin1 -mdoc2html boot.8   > boot.html8.tmp && mv -f boot.html8.tmp boot.html8;  fi
--- all-man9 ---
--- evcnt.html9 ---
#    format  man9/evcnt.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  evcnt.9 > evcnt.html9.tmp &&  mv -f evcnt.html9.tmp evcnt.html9;  else  groff -Tlatin1 -mdoc2html evcnt.9   > evcnt.html9.tmp && mv -f evcnt.html9.tmp evcnt.html9;  fi
--- all-man4 ---
--- hifn.html4 ---
#    format  man4/hifn.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hifn.4 > hifn.html4.tmp &&  mv -f hifn.html4.tmp hifn.html4;  else  groff -Tlatin1 -mdoc2html hifn.4   > hifn.html4.tmp && mv -f hifn.html4.tmp hifn.html4;  fi
--- all-man9 ---
--- extattr.html9 ---
--- all-man8 ---
--- dosboot.html8 ---
--- all-man9 ---
#    format  man9/extattr.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  extattr.9 > extattr.html9.tmp &&  mv -f extattr.html9.tmp extattr.html9;  else  groff -Tlatin1 -mdoc2html extattr.9   > extattr.html9.tmp && mv -f extattr.html9.tmp extattr.html9;  fi
--- all-man8 ---
#    format  man8.x86/dosboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  dosboot.8 > dosboot.html8.tmp &&  mv -f dosboot.html8.tmp dosboot.html8;  else  groff -Tlatin1 -mdoc2html dosboot.8   > dosboot.html8.tmp && mv -f dosboot.html8.tmp dosboot.html8;  fi
--- all-man4 ---
--- hme.html4 ---
#    format  man4/hme.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hme.4 > hme.html4.tmp &&  mv -f hme.html4.tmp hme.html4;  else  groff -Tlatin1 -mdoc2html hme.4   > hme.html4.tmp && mv -f hme.html4.tmp hme.html4;  fi
--- all-man9 ---
--- extent.html9 ---
--- all-man8 ---
--- boot_console.html8 ---
--- all-man9 ---
#    format  man9/extent.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  extent.9 > extent.html9.tmp &&  mv -f extent.html9.tmp extent.html9;  else  groff -Tlatin1 -mdoc2html extent.9   > extent.html9.tmp && mv -f extent.html9.tmp extent.html9;  fi
--- all-man8 ---
#    format  man8.x86/boot_console.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  boot_console.8 > boot_console.html8.tmp &&  mv -f boot_console.html8.tmp boot_console.html8;  else  groff -Tlatin1 -mdoc2html boot_console.8   > boot_console.html8.tmp && mv -f boot_console.html8.tmp boot_console.html8;  fi
--- all-man4 ---
--- hpacel.html4 ---
#    format  man4/hpacel.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hpacel.4 > hpacel.html4.tmp &&  mv -f hpacel.html4.tmp hpacel.html4;  else  groff -Tlatin1 -mdoc2html hpacel.4   > hpacel.html4.tmp && mv -f hpacel.html4.tmp hpacel.html4;  fi
--- all-man8 ---
--- multiboot.html8 ---
--- all-man9 ---
--- file.html9 ---
--- all-man8 ---
#    format  man8.x86/multiboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  multiboot.8 > multiboot.html8.tmp &&  mv -f multiboot.html8.tmp multiboot.html8;  else  groff -Tlatin1 -mdoc2html multiboot.8   > multiboot.html8.tmp && mv -f multiboot.html8.tmp multiboot.html8;  fi
--- all-man9 ---
#    format  man9/file.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  file.9 > file.html9.tmp &&  mv -f file.html9.tmp file.html9;  else  groff -Tlatin1 -mdoc2html file.9   > file.html9.tmp && mv -f file.html9.tmp file.html9;  fi
--- all-man4 ---
--- hpqlb.html4 ---
#    format  man4/hpqlb.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hpqlb.4 > hpqlb.html4.tmp &&  mv -f hpqlb.html4.tmp hpqlb.html4;  else  groff -Tlatin1 -mdoc2html hpqlb.4   > hpqlb.html4.tmp && mv -f hpqlb.html4.tmp hpqlb.html4;  fi
--- all-man0 ---
../man4/man4.sparc64/intro.4
--- all-man9 ---
--- fileassoc.html9 ---
--- all-man8 ---
--- pxeboot.html8 ---
--- all-man9 ---
#    format  man9/fileassoc.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fileassoc.9 > fileassoc.html9.tmp &&  mv -f fileassoc.html9.tmp fileassoc.html9;  else  groff -Tlatin1 -mdoc2html fileassoc.9   > fileassoc.html9.tmp && mv -f fileassoc.html9.tmp fileassoc.html9;  fi
--- all-man8 ---
#    format  man8.x86/pxeboot.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  pxeboot.8 > pxeboot.html8.tmp &&  mv -f pxeboot.html8.tmp pxeboot.html8;  else  groff -Tlatin1 -mdoc2html pxeboot.8   > pxeboot.html8.tmp && mv -f pxeboot.html8.tmp pxeboot.html8;  fi
--- all-man4 ---
--- hptide.html4 ---
#    format  man4/hptide.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hptide.4 > hptide.html4.tmp &&  mv -f hptide.html4.tmp hptide.html4;  else  groff -Tlatin1 -mdoc2html hptide.4   > hptide.html4.tmp && mv -f hptide.html4.tmp hptide.html4;  fi
--- all-man9 ---
--- filedesc.html9 ---
--- all-man8 ---
--- mbr.html8 ---
--- all-man9 ---
#    format  man9/filedesc.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  filedesc.9 > filedesc.html9.tmp &&  mv -f filedesc.html9.tmp filedesc.html9;  else  groff -Tlatin1 -mdoc2html filedesc.9   > filedesc.html9.tmp && mv -f filedesc.html9.tmp filedesc.html9;  fi
--- all-man8 ---
#    format  man8.x86/mbr.html8
if test "" != "yes"; then  mandoc -Thtml -Oman=../../html%S/%N.html,style=../../style.css  mbr.8 > mbr.html8.tmp &&  mv -f mbr.html8.tmp mbr.html8;  else  groff -Tlatin1 -mdoc2html mbr.8   > mbr.html8.tmp && mv -f mbr.html8.tmp mbr.html8;  fi
--- all-man4 ---
--- hythygtemp.html4 ---
#    format  man4/hythygtemp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  hythygtemp.4 > hythygtemp.html4.tmp &&  mv -f hythygtemp.html4.tmp hythygtemp.html4;  else  groff -Tlatin1 -mdoc2html hythygtemp.4   > hythygtemp.html4.tmp && mv -f hythygtemp.html4.tmp hythygtemp.html4;  fi
--- all-man9 ---
--- firmload.html9 ---
--- all-man9lua ---
--- all-man9 ---
#    format  man9/firmload.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  firmload.9 > firmload.html9.tmp &&  mv -f firmload.html9.tmp firmload.html9;  else  groff -Tlatin1 -mdoc2html firmload.9   > firmload.html9.tmp && mv -f firmload.html9.tmp firmload.html9;  fi
--- all-man9lua ---
all ===> man9lua
--- all-man4 ---
--- ibmcd.html4 ---
#    format  man4/ibmcd.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ibmcd.4 > ibmcd.html4.tmp &&  mv -f ibmcd.html4.tmp ibmcd.html4;  else  groff -Tlatin1 -mdoc2html ibmcd.4   > ibmcd.html4.tmp && mv -f ibmcd.html4.tmp ibmcd.html4;  fi
--- all-man9 ---
--- flash.html9 ---
#    format  man9/flash.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  flash.9 > flash.html9.tmp &&  mv -f flash.html9.tmp flash.html9;  else  groff -Tlatin1 -mdoc2html flash.9   > flash.html9.tmp && mv -f flash.html9.tmp flash.html9;  fi
--- all-man9lua ---
--- systm.html9lua ---
--- all-man4 ---
--- ibmhawk.html4 ---
--- all-man9lua ---
#    format  man9lua/systm.html9lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  systm.9lua > systm.html9lua.tmp &&  mv -f systm.html9lua.tmp systm.html9lua;  else  groff -Tlatin1 -mdoc2html systm.9lua   > systm.html9lua.tmp && mv -f systm.html9lua.tmp systm.html9lua;  fi
--- all-man4 ---
#    format  man4/ibmhawk.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ibmhawk.4 > ibmhawk.html4.tmp &&  mv -f ibmhawk.html4.tmp ibmhawk.html4;  else  groff -Tlatin1 -mdoc2html ibmhawk.4   > ibmhawk.html4.tmp && mv -f ibmhawk.html4.tmp ibmhawk.html4;  fi
--- all-man9 ---
--- fork1.html9 ---
#    format  man9/fork1.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fork1.9 > fork1.html9.tmp &&  mv -f fork1.html9.tmp fork1.html9;  else  groff -Tlatin1 -mdoc2html fork1.9   > fork1.html9.tmp && mv -f fork1.html9.tmp fork1.html9;  fi
--- all-man4 ---
--- ichsmb.html4 ---
--- all-man9lua ---
--- intro.html9lua ---
--- all-man4 ---
#    format  man4/ichsmb.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  ichsmb.4 > ichsmb.html4.tmp &&  mv -f ichsmb.html4.tmp ichsmb.html4;  else  groff -Tlatin1 -mdoc2html ichsmb.4   > ichsmb.html4.tmp && mv -f ichsmb.html4.tmp ichsmb.html4;  fi
--- all-man9lua ---
#    format  man9lua/intro.html9lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  intro.9lua > intro.html9lua.tmp &&  mv -f intro.html9lua.tmp intro.html9lua;  else  groff -Tlatin1 -mdoc2html intro.9lua   > intro.html9lua.tmp && mv -f intro.html9lua.tmp intro.html9lua;  fi
--- all-man9 ---
--- fsetown.html9 ---
#    format  man9/fsetown.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fsetown.9 > fsetown.html9.tmp &&  mv -f fsetown.html9.tmp fsetown.html9;  else  groff -Tlatin1 -mdoc2html fsetown.9   > fsetown.html9.tmp && mv -f fsetown.html9.tmp fsetown.html9;  fi
--- all-man4 ---
--- icmp.html4 ---
--- all-man9lua ---
--- pmf.html9lua ---
--- all-man4 ---
#    format  man4/icmp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  icmp.4 > icmp.html4.tmp &&  mv -f icmp.html4.tmp icmp.html4;  else  groff -Tlatin1 -mdoc2html icmp.4   > icmp.html4.tmp && mv -f icmp.html4.tmp icmp.html4;  fi
--- all-man9lua ---
#    format  man9lua/pmf.html9lua
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  pmf.9lua > pmf.html9lua.tmp &&  mv -f pmf.html9lua.tmp pmf.html9lua;  else  groff -Tlatin1 -mdoc2html pmf.9lua   > pmf.html9lua.tmp && mv -f pmf.html9lua.tmp pmf.html9lua;  fi
--- all-man9 ---
--- fstrans.html9 ---
#    format  man9/fstrans.html9
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  fstrans.9 > fstrans.html9.tmp &&  mv -f fstrans.html9.tmp fstrans.html9;  else  groff -Tlatin1 -mdoc2html fstrans.9   > fstrans.html9.tmp && mv -f fstrans.html9.tmp fstrans.html9;  fi
--- all-man4 ---
--- icp.html4 ---
--- all-/private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man/../../sys/rump/share/man ---
--- all-man4 ---
#    format  man4/icp.html4
if test "" != "yes"; then  mandoc -Thtml -Oman=../html%S/%N.html,style=../style.css  icp.4 > icp.html4.tmp &&  mv -f icp.html4.tmp icp.html4;  else  groff -Tlatin1 -mdoc2html icp.4   > icp.html4.tmp && mv -f icp.html4.tmp icp.html4;  fi
--- all-/private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man/../../sys/rump/share/man ---
all ===> /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man/../../sys/rump/share/man
main: line 1: cd: /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man/../../sys/rump/share/man: No such file or directory
*** [all-/private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man/../../sys/rump/share/man] Error code 1

make: stopped in /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man
--- all-man9 ---
A failure has been detected in another branch of the parallel make

make[1]: stopped in /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man/man9
--- all-man4 ---
A failure has been detected in another branch of the parallel make

make[1]: stopped in /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man/man4
--- all-man9 ---
*** [all-man9] Error code 2

make: stopped in /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man
--- all-man4 ---
*** [all-man4] Error code 2

make: stopped in /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man
--- all-man0 ---
../man4/man4.sun2/intro.4
../man4/man4.sun3/intro.4
../man4/man4.vax/intro.4
../man4/man4.x68k/intro.4
grops:<standard input> (<standard input>):1345: duplicate 'x T' command
grops:<standard input> (<standard input>):1346: duplicate 'x res' command
grops:<standard input> (<standard input>):1346: warning: too many arguments on current line
grops:<standard input> (<standard input>):1347: duplicate 'x init' command
grops:<standard input> (<standard input>):5561: duplicate 'x T' command
grops:<standard input> (<standard input>):5562: duplicate 'x res' command
grops:<standard input> (<standard input>):5562: warning: too many arguments on current line
grops:<standard input> (<standard input>):5563: duplicate 'x init' command
grops:<standard input> (<standard input>):7423: duplicate 'x T' command
grops:<standard input> (<standard input>):7424: duplicate 'x res' command
grops:<standard input> (<standard input>):7424: warning: too many arguments on current line
grops:<standard input> (<standard input>):7425: duplicate 'x init' command
grops:<standard input> (<standard input>):9178: duplicate 'x T' command
grops:<standard input> (<standard input>):9179: duplicate 'x res' command
grops:<standard input> (<standard input>):9179: warning: too many arguments on current line
grops:<standard input> (<standard input>):9180: duplicate 'x init' command
grops:<standard input> (<standard input>):10706: duplicate 'x T' command
grops:<standard input> (<standard input>):10707: duplicate 'x res' command
grops:<standard input> (<standard input>):10707: warning: too many arguments on current line
grops:<standard input> (<standard input>):10708: duplicate 'x init' command
grops:<standard input> (<standard input>):11810: duplicate 'x T' command
grops:<standard input> (<standard input>):11811: duplicate 'x res' command
grops:<standard input> (<standard input>):11811: warning: too many arguments on current line
grops:<standard input> (<standard input>):11812: duplicate 'x init' command
grops:<standard input> (<standard input>):13044: duplicate 'x T' command
grops:<standard input> (<standard input>):13045: duplicate 'x res' command
grops:<standard input> (<standard input>):13045: warning: too many arguments on current line
grops:<standard input> (<standard input>):13046: duplicate 'x init' command
grops:<standard input> (<standard input>):14544: duplicate 'x T' command
grops:<standard input> (<standard input>):14545: duplicate 'x res' command
grops:<standard input> (<standard input>):14545: warning: too many arguments on current line
grops:<standard input> (<standard input>):14546: duplicate 'x init' command
grops:<standard input> (<standard input>):16881: duplicate 'x T' command
grops:<standard input> (<standard input>):16882: duplicate 'x res' command
grops:<standard input> (<standard input>):16882: warning: too many arguments on current line
grops:<standard input> (<standard input>):16883: duplicate 'x init' command
grops:<standard input> (<standard input>):18356: duplicate 'x T' command
grops:<standard input> (<standard input>):18357: duplicate 'x res' command
grops:<standard input> (<standard input>):18357: warning: too many arguments on current line
grops:<standard input> (<standard input>):18358: duplicate 'x init' command
grops:<standard input> (<standard input>):19865: duplicate 'x T' command
grops:<standard input> (<standard input>):19866: duplicate 'x res' command
grops:<standard input> (<standard input>):19866: warning: too many arguments on current line
grops:<standard input> (<standard input>):19867: duplicate 'x init' command
grops:<standard input> (<standard input>):23019: duplicate 'x T' command
grops:<standard input> (<standard input>):23020: duplicate 'x res' command
grops:<standard input> (<standard input>):23020: warning: too many arguments on current line
grops:<standard input> (<standard input>):23021: duplicate 'x init' command
grops:<standard input> (<standard input>):25688: duplicate 'x T' command
grops:<standard input> (<standard input>):25689: duplicate 'x res' command
grops:<standard input> (<standard input>):25689: warning: too many arguments on current line
grops:<standard input> (<standard input>):25690: duplicate 'x init' command
grops:<standard input> (<standard input>):26948: duplicate 'x T' command
grops:<standard input> (<standard input>):26949: duplicate 'x res' command
grops:<standard input> (<standard input>):26949: warning: too many arguments on current line
grops:<standard input> (<standard input>):26950: duplicate 'x init' command
grops:<standard input> (<standard input>):28590: duplicate 'x T' command
grops:<standard input> (<standard input>):28591: duplicate 'x res' command
grops:<standard input> (<standard input>):28591: warning: too many arguments on current line
grops:<standard input> (<standard input>):28592: duplicate 'x init' command
grops:<standard input> (<standard input>):29968: duplicate 'x T' command
grops:<standard input> (<standard input>):29969: duplicate 'x res' command
grops:<standard input> (<standard input>):29969: warning: too many arguments on current line
grops:<standard input> (<standard input>):29970: duplicate 'x init' command
grops:<standard input> (<standard input>):32213: duplicate 'x T' command
grops:<standard input> (<standard input>):32214: duplicate 'x res' command
grops:<standard input> (<standard input>):32214: warning: too many arguments on current line
grops:<standard input> (<standard input>):32215: duplicate 'x init' command
grops:<standard input> (<standard input>):33414: duplicate 'x T' command
grops:<standard input> (<standard input>):33415: duplicate 'x res' command
grops:<standard input> (<standard input>):33415: warning: too many arguments on current line
grops:<standard input> (<standard input>):33416: duplicate 'x init' command
grops:<standard input> (<standard input>):34936: duplicate 'x T' command
grops:<standard input> (<standard input>):34937: duplicate 'x res' command
grops:<standard input> (<standard input>):34937: warning: too many arguments on current line
grops:<standard input> (<standard input>):34938: duplicate 'x init' command
grops:<standard input> (<standard input>):38069: duplicate 'x T' command
grops:<standard input> (<standard input>):38070: duplicate 'x res' command
grops:<standard input> (<standard input>):38070: warning: too many arguments on current line
grops:<standard input> (<standard input>):38071: duplicate 'x init' command
grops:<standard input> (<standard input>):39964: duplicate 'x T' command
grops:<standard input> (<standard input>):39965: duplicate 'x res' command
grops:<standard input> (<standard input>):39965: warning: too many arguments on current line
grops:<standard input> (<standard input>):39966: duplicate 'x init' command
grops:<standard input> (<standard input>):41277: duplicate 'x T' command
grops:<standard input> (<standard input>):41278: duplicate 'x res' command
grops:<standard input> (<standard input>):41278: warning: too many arguments on current line
grops:<standard input> (<standard input>):41279: duplicate 'x init' command
grops:<standard input> (<standard input>):42915: duplicate 'x T' command
grops:<standard input> (<standard input>):42916: duplicate 'x res' command
grops:<standard input> (<standard input>):42916: warning: too many arguments on current line
grops:<standard input> (<standard input>):42917: duplicate 'x init' command
grops:<standard input> (<standard input>):45039: duplicate 'x T' command
grops:<standard input> (<standard input>):45040: duplicate 'x res' command
grops:<standard input> (<standard input>):45040: warning: too many arguments on current line
grops:<standard input> (<standard input>):45041: duplicate 'x init' command
grops:<standard input> (<standard input>):46462: warning: no final 'x stop' command
../man5/intro.5
grops:<standard input> (<standard input>):138: warning: no final 'x stop' command
../man6/intro.6
grops:<standard input> (<standard input>):139: warning: no final 'x stop' command
../man7/intro.7
grops:<standard input> (<standard input>):644: warning: no final 'x stop' command
../man8/intro.8
grops:<standard input> (<standard input>):435: warning: no final 'x stop' command
../man9/intro.9
grops:<standard input> (<standard input>):4030: warning: no final 'x stop' command
A failure has been detected in another branch of the parallel make

make[1]: stopped in /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man/man0
*** [all-man0] Error code 2

make: stopped in /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man
4 errors

make: stopped in /private/tmp/nix-build-man-netbsd-9.1.drv-0/cvs-export/share/man
builder for '/nix/store/znwcrn9kiv520p6bq42irj8j433ka2q9-man-netbsd-9.1.drv' failed with exit code 2
error: build of '/nix/store/znwcrn9kiv520p6bq42irj8j433ka2q9-man-netbsd-9.1.drv' failed
```
