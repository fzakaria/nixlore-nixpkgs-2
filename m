From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fix cryptoSupport by making libgcrypt-config available
Date: Sun, 15 Nov 2026 10:27:54 +0000
Message-ID: <242920.c6892979043@nixpkgs.nixlore.dev>
In-Reply-To: <242920@nixpkgs.nixlore.dev>
References: <242920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242920#issuecomment-6892979043
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is necessary or relevant anymore.

build log with crypto
```
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/wgfnwj03869aypv2r5xylq7b7vqvvaz7-libxslt-1.1.45.tar.xz
source root is libxslt-1.1.45
setting SOURCE_DATE_EPOCH to timestamp 1764486005 of file "libxslt-1.1.45/libxslt/libxslt.syms"
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/id4ng0365zcsav1lx4zh7q3bdqgw0vnh-77-Use-a-dedicated-node-type-to-maintain-the-list-of-cached-rv-ts.patch
patching file libxslt/transform.c
Hunk #1 succeeded at 519 (offset 1 line).
Hunk #2 succeeded at 2265 (offset 1 line).
Hunk #3 succeeded at 2322 (offset 1 line).
Hunk #4 succeeded at 2368 (offset 1 line).
Hunk #5 succeeded at 2602 (offset 1 line).
Hunk #6 succeeded at 2697 (offset 1 line).
Hunk #7 succeeded at 2763 (offset 1 line).
Hunk #8 succeeded at 2893 (offset 1 line).
Hunk #9 succeeded at 3072 (offset 1 line).
Hunk #10 succeeded at 3120 (offset 1 line).
Hunk #11 succeeded at 3232 (offset 1 line).
Hunk #12 succeeded at 5319 (offset 1 line).
Hunk #13 succeeded at 5327 (offset 1 line).
patching file libxslt/variables.c
Hunk #17 succeeded at 2435 (offset 11 lines).
patching file libxslt/xsltInternals.h
Running phase: autoreconfPhase
@nix {"action":"setPhase","phase":"autoreconfPhase"}
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: no obvious need to run autopoint
autoreconf: running: aclocal --force -I m4
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in '.'.
libtoolize: copying file './ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: configure.ac: no need to run autopoint (confirmed)
autoreconf: running: aclocal --force -I m4
autoreconf: running: /nix/store/zl7zlw10yr7msc5i9s8xa5csdhbsihhb-autoconf-2.73/bin/autoconf --force
autoreconf: running: /nix/store/zl7zlw10yr7msc5i9s8xa5csdhbsihhb-autoconf-2.73/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:13: installing './compile'
configure.ac:70: installing './missing'
libexslt/Makefile.am: installing './depcomp'
autoreconf: configure.ac: not running make: --make not given
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45 --bindir=/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin --sbindir=/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/sbin --includedir=/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include --mandir=/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man --infodir=/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/info --docdir=/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt --libdir=/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib --libexecdir=/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/libexec --localedir=/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/share/locale --without-python '' --with-crypto
configure: WARNING: you should use --build, --host, --target
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C23 features... none needed
checking whether gcc understands -c and -o together... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for a BSD-compatible install... /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking dependency style of gcc... none
checking whether to enable maintainer-specific portions of Makefiles... yes
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C23 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking how to run the C preprocessor... gcc -E
checking for xmllint... /usr/bin/xmllint
checking for xsltproc... /usr/bin/xsltproc
checking pkg-config is at least version 0.9.0... yes
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin/sed
checking for grep that handles long lines and -e... /nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin/grep -E
checking for fgrep... /nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for file... file
checking for objdump... objdump
checking how to recognize dependent libraries... (cached) pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for ranlib... ranlib
checking for archiver @FILE support... @
checking for strip... strip
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/dd
checking how to truncate binary pipes... /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/dd bs=4096 count=1
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking which variant of shared library versioning to provide... (default) aix
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld -m elf_x86_64) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking for cos in -lm... yes
checking for sys/types.h... (cached) yes
checking for sys/time.h... yes
checking for unistd.h... (cached) yes
checking how to pass version script to the linker (ld -m elf_x86_64)... checking whether the linker accepts -Wl,--undefined-version... yes
 -Wl,--undefined-version -Wl,--version-script=
checking for pthread.h... yes
checking for pthread_join in -lpthread... yes
checking for locale.h... yes
checking for xlocale.h... no
checking for strxfrm_l... yes
checking for sys/timeb.h... yes
checking for sys/stat.h... (cached) yes
checking for sys/select.h... yes
checking for stat... yes
checking for _stat... no
checking for gettimeofday... yes
checking for localtime_r... yes
checking for gmtime_r... yes
checking for ftime... yes
checking for snprintf... yes
checking for vsnprintf... yes
checking for clock_gettime... yes
checking for perl... false
Enabling crypto support
checking for libgcrypt-config... no
checking for libgcrypt >= 1.1.42... yes
Crypto extensions will be available.
Enabling profiler
checking for xml2-config... no
checking for libxml-2.0 >= 2.15.1... yes
checking whether shared libraries will be built (required for plugins)... yes
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libxslt.pc
config.status: creating libexslt.pc
config.status: creating libxslt-config.cmake
config.status: creating libxslt/Makefile
config.status: creating libxslt/xsltconfig.h
config.status: creating libexslt/Makefile
config.status: creating libexslt/exsltconfig.h
config.status: creating xsltproc/Makefile
config.status: creating python/Makefile
config.status: creating python/setup.py
config.status: creating python/tests/Makefile
config.status: creating tests/Makefile
config.status: creating tests/xmlspec/Makefile
config.status: creating tests/multiple/Makefile
config.status: creating tests/xinclude/Makefile
config.status: creating tests/XSLTMark/Makefile
config.status: creating tests/docbook/Makefile
config.status: creating tests/fuzz/Makefile
config.status: creating doc/Makefile
config.status: creating doc/devhelp/Makefile
config.status: creating doc/EXSLT/devhelp/Makefile
config.status: creating xslt-config
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: -j10 SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash
make  all-recursive
make[1]: Entering directory '/build/libxslt-1.1.45'
Making all in libxslt
make[2]: Entering directory '/build/libxslt-1.1.45/libxslt'
  CC       attrvt.lo
  CC       xslt.lo
  CC       xsltlocale.lo
  CC       xsltutils.lo
  CC       pattern.lo
  CC       templates.lo
  CC       variables.lo
  CC       keys.lo
  CC       numbers.lo
  CC       extensions.lo
  CC       extra.lo
  CC       functions.lo
  CC       namespaces.lo
  CC       imports.lo
  CC       attributes.lo
  CC       documents.lo
  CC       preproc.lo
  CC       transform.lo
  CC       security.lo
  CCLD     libxslt.la
make[2]: Leaving directory '/build/libxslt-1.1.45/libxslt'
Making all in libexslt
make[2]: Entering directory '/build/libxslt-1.1.45/libexslt'
  CC       libexslt_la-exslt.lo
  CC       libexslt_la-crypto.lo
  CC       libexslt_la-math.lo
  CC       libexslt_la-sets.lo
  CC       libexslt_la-common.lo
  CC       libexslt_la-functions.lo
  CC       libexslt_la-strings.lo
  CC       libexslt_la-date.lo
  CC       libexslt_la-saxon.lo
  CC       libexslt_la-dynamic.lo
  CCLD     libexslt.la
make[2]: Leaving directory '/build/libxslt-1.1.45/libexslt'
Making all in xsltproc
make[2]: Entering directory '/build/libxslt-1.1.45/xsltproc'
  CC       xsltproc.o
  CCLD     xsltproc
make[2]: Leaving directory '/build/libxslt-1.1.45/xsltproc'
Making all in doc
make[2]: Entering directory '/build/libxslt-1.1.45/doc'
Making all in devhelp
make[3]: Entering directory '/build/libxslt-1.1.45/doc/devhelp'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxslt-1.1.45/doc/devhelp'
Making all in EXSLT/devhelp
make[3]: Entering directory '/build/libxslt-1.1.45/doc/EXSLT/devhelp'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxslt-1.1.45/doc/EXSLT/devhelp'
make[3]: Entering directory '/build/libxslt-1.1.45/doc'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/doc'
make[2]: Leaving directory '/build/libxslt-1.1.45/doc'
Making all in tests
make[2]: Entering directory '/build/libxslt-1.1.45/tests'
Making all in xmlspec
make[3]: Entering directory '/build/libxslt-1.1.45/tests/xmlspec'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/xmlspec'
Making all in multiple
make[3]: Entering directory '/build/libxslt-1.1.45/tests/multiple'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/multiple'
Making all in xinclude
make[3]: Entering directory '/build/libxslt-1.1.45/tests/xinclude'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/xinclude'
Making all in XSLTMark
make[3]: Entering directory '/build/libxslt-1.1.45/tests/XSLTMark'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/XSLTMark'
Making all in docbook
make[3]: Entering directory '/build/libxslt-1.1.45/tests/docbook'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/docbook'
Making all in fuzz
make[3]: Entering directory '/build/libxslt-1.1.45/tests/fuzz'
make[3]: Nothing to be done for 'all'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/fuzz'
make[3]: Entering directory '/build/libxslt-1.1.45/tests'
make[3]: Nothing to be done for 'all-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests'
make[2]: Leaving directory '/build/libxslt-1.1.45/tests'
make[2]: Entering directory '/build/libxslt-1.1.45'
sed -e 's?\@XSLT_LIBDIR\@?-L/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib?g' \
    -e 's?\@XSLT_INCLUDEDIR\@?-I/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include?g' \
    -e 's?\@VERSION\@?1.1.45?g' \
    -e 's?\@XSLT_LIBS\@?-lxslt -L/nix/store/wa7a9r7b6asfir8r8wdp7wbzx3dj8qhm-libxml2-2.15.4/lib -lxml2 ?g' \
    -e 's?\@XSLT_PRIVATE_LIBS\@?-lm?g' \
       < ./xsltConf.sh.in > xsltConf.tmp \
&& mv xsltConf.tmp xsltConf.sh
make[2]: Leaving directory '/build/libxslt-1.1.45'
make[1]: Leaving directory '/build/libxslt-1.1.45'
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
install flags: -j10 SHELL=/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash pkgconfigdir=/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/lib/pkgconfig m4datadir=/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/share/aclocal aclocaldir=/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/share/aclocal install
Making install in libxslt
make[1]: Entering directory '/build/libxslt-1.1.45/libxslt'
make[2]: Entering directory '/build/libxslt-1.1.45/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include/libxslt'
 /nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash ../libtool   --mode=install /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c   libxslt.la '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man/man3'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 xsltconfig.h '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 xslt.h xsltutils.h pattern.h templates.h variables.h keys.h numbersInternals.h extensions.h extra.h functions.h namespaces.h imports.h attributes.h documents.h preproc.h transform.h transformInternals.h security.h xsltInternals.h xsltexports.h xsltlocale.h '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 libxslt.3 '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man/man3'
libtool: install: /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c .libs/libxslt.so.1.1.45 /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/libxslt.so.1.1.45
libtool: install: (cd /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib && { ln -s -f libxslt.so.1.1.45 libxslt.so.1 || { rm -f libxslt.so.1 && ln -s libxslt.so.1.1.45 libxslt.so.1; }; })
libtool: install: (cd /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib && { ln -s -f libxslt.so.1.1.45 libxslt.so || { rm -f libxslt.so && ln -s libxslt.so.1.1.45 libxslt.so; }; })
libtool: install: /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c .libs/libxslt.lai /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/libxslt.la
libtool: finish: PATH="/nix/store/mhq8zg6nwlv2fjhqac0ikvl9f541irp3-pkg-config-wrapper-0.29.2/bin:/nix/store/zl7zlw10yr7msc5i9s8xa5csdhbsihhb-autoconf-2.73/bin:/nix/store/mwdd3nly8pzlcm6xr420wdka1723g9rh-automake-1.19/bin:/nix/store/5fqzqh8jg38w6m3xn76gymn44n0n5bwm-gettext-1.0/bin:/nix/store/3vwscgi3im29dqvp5izkmipy6jb8x1sf-libtool-2.6.2/bin:/nix/store/dpfl1jgh80jki2a53i6i1gx19lccvk9f-gnum4-1.4.21/bin:/nix/store/kfsjrlmpvyxha1xfpkl9w38zykkz194a-file-5.48/bin:/nix/store/61x24n3w879ayzpcjzijqsg1pc2lvavy-patchelf-0.15.2/bin:/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin:/nix/store/rp1zq1p0rjfdg99rb2cfs14871y6cqaj-gcc-16.2.0/bin:/nix/store/53wag47axb3bjnwn0imzksh4c9w3mgx7-glibc-2.44-57-bin/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/vpk4jmp902lmp1jgv9k9265hvybh8b1p-binutils-wrapper-2.46/bin:/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/4ar4316ix4npp991142wq8x5i129c7pd-diffutils-3.12/bin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/6jw5614njszmn5v325j9lq1fwp4p6lyx-gawk-5.4.1/bin:/nix/store/7g2i4irm3d2yvbwan7c3gr4pkgwc313p-gnutar-1.35/bin:/nix/store/pd6kmgkpz1bmpck9sc2yr520hmvrzm1l-gzip-1.15/bin:/nix/store/ic27066xy2xgdddziwnnh7kl6gx25mps-bzip2-1.0.8-bin/bin:/nix/store/xajdnxzflx2calfnqvvjh5zb6lmmjiaa-gnumake-4.4.1/bin:/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin:/nix/store/jjx4z5lamb00psmiyag0fqmc8gy2i640-patch-2.8.1/bin:/nix/store/6mm66zaj29q72pcax4xhzgh4vwp6qy0y-xz-5.8.4-bin/bin:/nix/store/4d81lw0vjpxpaf3d5shahwp2a3hs446s-file-5.48/bin:/sbin" ldconfig -n /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib
----------------------------------------------------------------------
Libraries have been installed in:
   /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the '-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the 'LD_RUN_PATH' environment variable
     during linking
   - use the '-Wl,-rpath -Wl,LIBDIR' linker flag

After a 'make install' for many GNU/Linux systems, 'ldconfig LIBDIR'
may need to be executed to help locate newly installed libraries,
but you should consult with a system administrator before updating
the shared library cache as this should be done with great care
and consideration. (See the 'Platform-specific configuration notes'
section of the documentation for more information.)

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
make  install-exec-hook
make[3]: Entering directory '/build/libxslt-1.1.45/libxslt'
make[3]: Nothing to be done for 'install-exec-hook'.
make[3]: Leaving directory '/build/libxslt-1.1.45/libxslt'
make[2]: Leaving directory '/build/libxslt-1.1.45/libxslt'
make[1]: Leaving directory '/build/libxslt-1.1.45/libxslt'
Making install in libexslt
make[1]: Entering directory '/build/libxslt-1.1.45/libexslt'
make[2]: Entering directory '/build/libxslt-1.1.45/libexslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man/man3'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include/libexslt'
 /nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash ../libtool   --mode=install /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c   libexslt.la '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include/libexslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 exsltconfig.h '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include/libexslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 exslt.h exsltexports.h '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/include/libexslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 libexslt.3 '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man/man3'
libtool: warning: relinking 'libexslt.la'
libtool: install: (cd /build/libxslt-1.1.45/libexslt; /nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash "/build/libxslt-1.1.45/libtool"  --silent --tag CC --mode=relink gcc -Wall -Wextra -Wshadow -Wpointer-arith -Wcast-align -Wwrite-strings -Waggregate-return -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Winline -Wredundant-decls -I/nix/store/y20xzn5n8gaa6ax0ndk4d7wnm0h2wb4b-libxml2-2.15.4-dev/include/libxml2 -I/nix/store/f99kqh9r9hcmns6llzk9j4xlr7k9r2zc-libgcrypt-1.12.4-dev/include -g -O2 -no-undefined -version-info 8:25:8 -o libexslt.la -rpath /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib libexslt_la-exslt.lo libexslt_la-common.lo libexslt_la-crypto.lo libexslt_la-math.lo libexslt_la-sets.lo libexslt_la-functions.lo libexslt_la-strings.lo libexslt_la-date.lo libexslt_la-saxon.lo libexslt_la-dynamic.lo ../libxslt/libxslt.la -L/nix/store/wa7a9r7b6asfir8r8wdp7wbzx3dj8qhm-libxml2-2.15.4/lib -lxml2 -L/nix/store/aaxqsmdi1n0250rask9qrs8qn6m1fmx5-libgcrypt-1.12.4-lib/lib -lgcrypt -lm )
libtool: install: /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c .libs/libexslt.so.0.8.25T /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/libexslt.so.0.8.25
libtool: install: (cd /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib && { ln -s -f libexslt.so.0.8.25 libexslt.so.0 || { rm -f libexslt.so.0 && ln -s libexslt.so.0.8.25 libexslt.so.0; }; })
libtool: install: (cd /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib && { ln -s -f libexslt.so.0.8.25 libexslt.so || { rm -f libexslt.so && ln -s libexslt.so.0.8.25 libexslt.so; }; })
libtool: install: /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c .libs/libexslt.lai /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/libexslt.la
libtool: finish: PATH="/nix/store/mhq8zg6nwlv2fjhqac0ikvl9f541irp3-pkg-config-wrapper-0.29.2/bin:/nix/store/zl7zlw10yr7msc5i9s8xa5csdhbsihhb-autoconf-2.73/bin:/nix/store/mwdd3nly8pzlcm6xr420wdka1723g9rh-automake-1.19/bin:/nix/store/5fqzqh8jg38w6m3xn76gymn44n0n5bwm-gettext-1.0/bin:/nix/store/3vwscgi3im29dqvp5izkmipy6jb8x1sf-libtool-2.6.2/bin:/nix/store/dpfl1jgh80jki2a53i6i1gx19lccvk9f-gnum4-1.4.21/bin:/nix/store/kfsjrlmpvyxha1xfpkl9w38zykkz194a-file-5.48/bin:/nix/store/61x24n3w879ayzpcjzijqsg1pc2lvavy-patchelf-0.15.2/bin:/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin:/nix/store/rp1zq1p0rjfdg99rb2cfs14871y6cqaj-gcc-16.2.0/bin:/nix/store/53wag47axb3bjnwn0imzksh4c9w3mgx7-glibc-2.44-57-bin/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/vpk4jmp902lmp1jgv9k9265hvybh8b1p-binutils-wrapper-2.46/bin:/nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin:/nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin:/nix/store/5zsc280i2i7bqgjn7kln87w1ss6li22f-findutils-4.11.0/bin:/nix/store/4ar4316ix4npp991142wq8x5i129c7pd-diffutils-3.12/bin:/nix/store/x275j18p7dx6kv7vfj45saapbhbljia4-gnused-4.10/bin:/nix/store/5sgjjiqn90zmvlvlgadw7ss00nn3hpjb-gnugrep-3.12/bin:/nix/store/6jw5614njszmn5v325j9lq1fwp4p6lyx-gawk-5.4.1/bin:/nix/store/7g2i4irm3d2yvbwan7c3gr4pkgwc313p-gnutar-1.35/bin:/nix/store/pd6kmgkpz1bmpck9sc2yr520hmvrzm1l-gzip-1.15/bin:/nix/store/ic27066xy2xgdddziwnnh7kl6gx25mps-bzip2-1.0.8-bin/bin:/nix/store/xajdnxzflx2calfnqvvjh5zb6lmmjiaa-gnumake-4.4.1/bin:/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin:/nix/store/jjx4z5lamb00psmiyag0fqmc8gy2i640-patch-2.8.1/bin:/nix/store/6mm66zaj29q72pcax4xhzgh4vwp6qy0y-xz-5.8.4-bin/bin:/nix/store/4d81lw0vjpxpaf3d5shahwp2a3hs446s-file-5.48/bin:/sbin" ldconfig -n /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib
----------------------------------------------------------------------
Libraries have been installed in:
   /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib

If you ever happen to want to link against installed libraries
in a given directory, LIBDIR, you must either use libtool, and
specify the full pathname of the library, or use the '-LLIBDIR'
flag during linking and do at least one of the following:
   - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
     during execution
   - add LIBDIR to the 'LD_RUN_PATH' environment variable
     during linking
   - use the '-Wl,-rpath -Wl,LIBDIR' linker flag

After a 'make install' for many GNU/Linux systems, 'ldconfig LIBDIR'
may need to be executed to help locate newly installed libraries,
but you should consult with a system administrator before updating
the shared library cache as this should be done with great care
and consideration. (See the 'Platform-specific configuration notes'
section of the documentation for more information.)

See any operating system documentation about shared libraries for
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
make[2]: Leaving directory '/build/libxslt-1.1.45/libexslt'
make[1]: Leaving directory '/build/libxslt-1.1.45/libexslt'
Making install in xsltproc
make[1]: Entering directory '/build/libxslt-1.1.45/xsltproc'
make[2]: Entering directory '/build/libxslt-1.1.45/xsltproc'
make[2]: Nothing to be done for 'install-data-am'.
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin'
  /nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/bash ../libtool   --mode=install /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c xsltproc '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin'
libtool: install: /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c .libs/xsltproc /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin/xsltproc
make[2]: Leaving directory '/build/libxslt-1.1.45/xsltproc'
make[1]: Leaving directory '/build/libxslt-1.1.45/xsltproc'
Making install in doc
make[1]: Entering directory '/build/libxslt-1.1.45/doc'
Making install in devhelp
make[2]: Entering directory '/build/libxslt-1.1.45/doc/devhelp'
make[3]: Entering directory '/build/libxslt-1.1.45/doc/devhelp'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/share/gtk-doc/html/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 libxslt.devhelp2 general.html index.html libxslt-attributes.html libxslt-documents.html libxslt-extensions.html libxslt-extra.html libxslt-functions.html libxslt-imports.html libxslt-keys.html libxslt-namespaces.html libxslt-numbersInternals.html libxslt-pattern.html libxslt-preproc.html libxslt-security.html libxslt-templates.html libxslt-transform.html libxslt-variables.html libxslt-xsltexports.html libxslt-xslt.html libxslt-xsltInternals.html libxslt-xsltlocale.html libxslt-xsltutils.html home.png left.png right.png up.png style.css '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/share/gtk-doc/html/libxslt'
make[3]: Leaving directory '/build/libxslt-1.1.45/doc/devhelp'
make[2]: Leaving directory '/build/libxslt-1.1.45/doc/devhelp'
Making install in EXSLT/devhelp
make[2]: Entering directory '/build/libxslt-1.1.45/doc/EXSLT/devhelp'
make[3]: Entering directory '/build/libxslt-1.1.45/doc/EXSLT/devhelp'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/share/gtk-doc/html/libexslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 libexslt.devhelp2 general.html index.html libexslt-exsltexports.html libexslt-exslt.html home.png left.png right.png up.png style.css '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/share/gtk-doc/html/libexslt'
make[3]: Leaving directory '/build/libxslt-1.1.45/doc/EXSLT/devhelp'
make[2]: Leaving directory '/build/libxslt-1.1.45/doc/EXSLT/devhelp'
make[2]: Entering directory '/build/libxslt-1.1.45/doc'
make[3]: Entering directory '/build/libxslt-1.1.45/doc'
make[3]: Nothing to be done for 'install-exec-am'.
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man/man1'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 xsltproc.1 '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man/man1'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt/tutorial2'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644  tutorial2/libxslt_pipes.c tutorial2/libxslt_pipes.html '/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt/tutorial2'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644  xsltproc.html '/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt/.'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt/tutorial'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644  tutorial/libxslt_tutorial.c tutorial/libxslttutorial.html '/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt/tutorial'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt/tutorial/images/callouts'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644  tutorial/images/callouts/1.png tutorial/images/callouts/10.png tutorial/images/callouts/2.png tutorial/images/callouts/3.png tutorial/images/callouts/4.png tutorial/images/callouts/5.png tutorial/images/callouts/6.png tutorial/images/callouts/7.png tutorial/images/callouts/8.png tutorial/images/callouts/9.png '/nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc/share/doc/libxslt/tutorial/images/callouts'
make[3]: Leaving directory '/build/libxslt-1.1.45/doc'
make[2]: Leaving directory '/build/libxslt-1.1.45/doc'
make[1]: Leaving directory '/build/libxslt-1.1.45/doc'
Making install in tests
make[1]: Entering directory '/build/libxslt-1.1.45/tests'
Making install in xmlspec
make[2]: Entering directory '/build/libxslt-1.1.45/tests/xmlspec'
make[3]: Entering directory '/build/libxslt-1.1.45/tests/xmlspec'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/xmlspec'
make[2]: Leaving directory '/build/libxslt-1.1.45/tests/xmlspec'
Making install in multiple
make[2]: Entering directory '/build/libxslt-1.1.45/tests/multiple'
make[3]: Entering directory '/build/libxslt-1.1.45/tests/multiple'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/multiple'
make[2]: Leaving directory '/build/libxslt-1.1.45/tests/multiple'
Making install in xinclude
make[2]: Entering directory '/build/libxslt-1.1.45/tests/xinclude'
make[3]: Entering directory '/build/libxslt-1.1.45/tests/xinclude'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/xinclude'
make[2]: Leaving directory '/build/libxslt-1.1.45/tests/xinclude'
Making install in XSLTMark
make[2]: Entering directory '/build/libxslt-1.1.45/tests/XSLTMark'
make[3]: Entering directory '/build/libxslt-1.1.45/tests/XSLTMark'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/XSLTMark'
make[2]: Leaving directory '/build/libxslt-1.1.45/tests/XSLTMark'
Making install in docbook
make[2]: Entering directory '/build/libxslt-1.1.45/tests/docbook'
make[3]: Entering directory '/build/libxslt-1.1.45/tests/docbook'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/docbook'
make[2]: Leaving directory '/build/libxslt-1.1.45/tests/docbook'
Making install in fuzz
make[2]: Entering directory '/build/libxslt-1.1.45/tests/fuzz'
make[3]: Entering directory '/build/libxslt-1.1.45/tests/fuzz'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests/fuzz'
make[2]: Leaving directory '/build/libxslt-1.1.45/tests/fuzz'
make[2]: Entering directory '/build/libxslt-1.1.45/tests'
make[3]: Entering directory '/build/libxslt-1.1.45/tests'
make[3]: Nothing to be done for 'install-exec-am'.
make[3]: Nothing to be done for 'install-data-am'.
make[3]: Leaving directory '/build/libxslt-1.1.45/tests'
make[2]: Leaving directory '/build/libxslt-1.1.45/tests'
make[1]: Leaving directory '/build/libxslt-1.1.45/tests'
make[1]: Entering directory '/build/libxslt-1.1.45'
make[2]: Entering directory '/build/libxslt-1.1.45'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/cmake/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/cmake/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/mkdir -p '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/lib/pkgconfig'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 libxslt-config.cmake '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/cmake/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c xslt-config '/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 xsltConf.sh '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 FindGcrypt.cmake '/nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/cmake/libxslt'
 /nix/store/a50ml7za6h61m4mv4cdbvkl33c6sx5yn-coreutils-9.12/bin/install -c -m 644 libxslt.pc libexslt.pc '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/lib/pkgconfig'
make[2]: Leaving directory '/build/libxslt-1.1.45'
make[1]: Leaving directory '/build/libxslt-1.1.45'
Running phase: fixupPhase
@nix {"action":"setPhase","phase":"fixupPhase"}
patching script interpreter paths in /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin/xslt-config
/nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin/xslt-config: interpreter directive changed from "#! /bin/sh" to "/nix/store/hasnvc0j36gg6qrdsfcx7yivx3c2bpqr-bash-5.3p20/bin/sh"
Moving /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/share/gtk-doc to /nix/store/i373hjz99n2rid1d443v9r8vn9fwvp68-libxslt-1.1.45-devdoc/share/gtk-doc
Removing empty /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/share/ and (possibly) its parents
Moving /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man/man3 to /nix/store/i373hjz99n2rid1d443v9r8vn9fwvp68-libxslt-1.1.45-devdoc/share/man/man3
Moving /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/cmake to /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/lib/cmake
Patching '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/lib/pkgconfig/libexslt.pc' includedir to output /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev
Patching '/nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/lib/pkgconfig/libxslt.pc' includedir to output /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc
checking for references to /build/ in /nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc...
patching script interpreter paths in /nix/store/0klqgvnffx7arclxnvymkkahy0s9vi8g-libxslt-1.1.45-doc
shrinking RPATHs of ELF executables and libraries in /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev
checking for references to /build/ in /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev...
patching script interpreter paths in /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev
stripping (with command strip and flags -S -p) in /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/i373hjz99n2rid1d443v9r8vn9fwvp68-libxslt-1.1.45-devdoc
checking for references to /build/ in /nix/store/i373hjz99n2rid1d443v9r8vn9fwvp68-libxslt-1.1.45-devdoc...
gzipping man pages under /nix/store/i373hjz99n2rid1d443v9r8vn9fwvp68-libxslt-1.1.45-devdoc/share/man/
patching script interpreter paths in /nix/store/i373hjz99n2rid1d443v9r8vn9fwvp68-libxslt-1.1.45-devdoc
shrinking RPATHs of ELF executables and libraries in /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin
shrinking /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin/xsltproc
checking for references to /build/ in /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin...
gzipping man pages under /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/share/man/
patching script interpreter paths in /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin
stripping (with command strip and flags -S -p) in /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45
shrinking /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/libxslt.so.1.1.45
shrinking /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/libexslt.so.0.8.25
checking for references to /build/ in /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45...
patching script interpreter paths in /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45
stripping (with command strip and flags -S -p) in /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib
Moving /nix/store/ijsbayza4aqxx52li5cb0m1rjx2gj1rw-libxslt-1.1.45-bin/bin/xslt-config to /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/bin/xslt-config
Moving /nix/store/skv5a56819naickrlll7k12rygrpc4fn-libxslt-1.1.45/lib/xsltConf.sh to /nix/store/z86gdp0mcc4xc1jgp6a70jdqp83bmzj0-libxslt-1.1.45-dev/lib/xsltConf.sh
```
The package does have strict deps now, moving gcrypt to native inputs is just wrong here. Pulling the -config from native explicitly would work, but i fail to see the need. The configure passes and claims to activate crypto, and `libexslt.so` does link `libgcrypt.so`. I didn't check exported symbols, but i think this is fine.
