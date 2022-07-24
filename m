From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pygobject fails to cross-compile (target: riscv64-linux) (host: x86_64-linux)
Date: Sun, 24 Jul 2022 20:15:06 +0000
Message-ID: <182735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182735
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because I'm trying to cross-build a fairly complicated system image, but, I also think this is one of the last remaining failures keeping me from blindly cross-compiling the whole shebang.

I do apologize, I'm really bad at keeping track of the pkgsCross usages to understand the best way to demonstrate this as a oneliner, but... this is what I've got:

```
this derivation will be built:
  /nix/store/mlc9w4g3w26jf445kpzhgjg4y2miavzn-python3.10-pygobject-3.42.1.drv
building '/nix/store/mlc9w4g3w26jf445kpzhgjg4y2miavzn-python3.10-pygobject-3.42.1.drv'...
python3.10-pygobject> Sourcing python-remove-tests-dir-hook
python3.10-pygobject> Sourcing python-catch-conflicts-hook.sh
python3.10-pygobject> Sourcing python-remove-bin-bytecode-hook.sh
python3.10-pygobject> Sourcing python-imports-check-hook.sh
python3.10-pygobject> Using pythonImportsCheckPhase
python3.10-pygobject> Sourcing python-namespaces-hook
python3.10-pygobject> unpacking sources
python3.10-pygobject> unpacking source archive /nix/store/kyhhyfgarkg9rflgkb1krjr8zyqszqkl-pygobject-3.42.1.tar.xz
python3.10-pygobject> source root is pygobject-3.42.1
python3.10-pygobject> setting SOURCE_DATE_EPOCH to timestamp 1650199597 of file pygobject-3.42.1/setup.cfg
python3.10-pygobject> patching sources
python3.10-pygobject> configuring
python3.10-pygobject> meson flags: --buildtype=plain         --libdir=/nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/lib --libexecdir=/nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/libexec         --bindir=/nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/bin --sbindir=/nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/sbin         --includedir=/nix/store/51lbfjxhv83cfjf6jlqa517c2a23qqwl-python3.10-pygobject-3.42.1-dev/include         --mandir=/nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/share/man --infodir=/nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/share/info         --localedir=/nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1
python3.10-pygobject> The Meson build system
python3.10-pygobject> Version: 0.61.2
python3.10-pygobject> Source dir: /build/pygobject-3.42.1
python3.10-pygobject> Build dir: /build/pygobject-3.42.1/build
python3.10-pygobject> Build type: native build
python3.10-pygobject> Project name: pygobject
python3.10-pygobject> Project version: 3.42.1
python3.10-pygobject> C compiler for the host machine: gcc (gcc 11.3.0 "gcc (GCC) 11.3.0")
python3.10-pygobject> C linker for the host machine: gcc ld.bfd 2.38
python3.10-pygobject> Host machine cpu family: x86_64
python3.10-pygobject> Host machine cpu: x86_64
python3.10-pygobject> Program python3 found: YES (/nix/store/ddhcwc8k9ma093n5vlpa9l617p4q2cax-python3-3.10.5/bin/python3)
python3.10-pygobject> WARNING: Python files installed by Meson might not be found by python interpreter.
python3.10-pygobject>  This warning can be avoided by setting "python.platlibdir" option.
python3.10-pygobject> WARNING: Python files installed by Meson might not be found by python interpreter.
python3.10-pygobject>  This warning can be avoided by setting "python.purelibdir" option.
python3.10-pygobject> Found pkg-config: /nix/store/157d7wxyh7wh2fvqqh0358dg8jn321wy-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
python3.10-pygobject> Run-time dependency gobject-introspection-1.0 found: YES 1.72.0
python3.10-pygobject> Run-time dependency glib-2.0 found: YES 2.72.3
python3.10-pygobject> Run-time dependency gobject-2.0 found: YES 2.72.3
python3.10-pygobject> Run-time dependency gio-2.0 found: YES 2.72.3
python3.10-pygobject> Run-time dependency gmodule-2.0 found: YES 2.72.3
python3.10-pygobject> Run-time dependency libffi found: YES 3.4.2
python3.10-pygobject> Run-time dependency cairo found: YES 1.16.0
python3.10-pygobject> Run-time dependency cairo-gobject found: YES 1.16.0
python3.10-pygobject> Run-time dependency py3cairo found: YES 1.20.1
python3.10-pygobject> Compiler for C supports arguments -Wall: YES
python3.10-pygobject> Compiler for C supports arguments -Warray-bounds: YES
python3.10-pygobject> Compiler for C supports arguments -Wcast-align: YES
python3.10-pygobject> Compiler for C supports arguments -Wduplicated-branches: YES
python3.10-pygobject> Compiler for C supports arguments -Wextra: YES
python3.10-pygobject> Compiler for C supports arguments -Wformat=2: YES
python3.10-pygobject> Compiler for C supports arguments -Wformat-nonliteral: YES
python3.10-pygobject> Compiler for C supports arguments -Wformat-security: YES
python3.10-pygobject> Compiler for C supports arguments -Wimplicit-function-declaration: YES
python3.10-pygobject> Compiler for C supports arguments -Winit-self: YES
python3.10-pygobject> Compiler for C supports arguments -Wjump-misses-init: YES
python3.10-pygobject> Compiler for C supports arguments -Wlogical-op: YES
python3.10-pygobject> Compiler for C supports arguments -Wmissing-declarations: YES
python3.10-pygobject> Compiler for C supports arguments -Wmissing-format-attribute: YES
python3.10-pygobject> Compiler for C supports arguments -Wmissing-include-dirs: YES
python3.10-pygobject> Compiler for C supports arguments -Wmissing-noreturn: YES
python3.10-pygobject> Compiler for C supports arguments -Wmissing-prototypes: YES
python3.10-pygobject> Compiler for C supports arguments -Wnested-externs: YES
python3.10-pygobject> Compiler for C supports arguments -Wnull-dereference: YES
python3.10-pygobject> Compiler for C supports arguments -Wold-style-definition: YES
python3.10-pygobject> Compiler for C supports arguments -Wpacked: YES
python3.10-pygobject> Compiler for C supports arguments -Wpointer-arith: YES
python3.10-pygobject> Compiler for C supports arguments -Wrestrict: YES
python3.10-pygobject> Compiler for C supports arguments -Wreturn-type: YES
python3.10-pygobject> Compiler for C supports arguments -Wshadow: YES
python3.10-pygobject> Compiler for C supports arguments -Wsign-compare: YES
python3.10-pygobject> Compiler for C supports arguments -Wstrict-aliasing: YES
python3.10-pygobject> Compiler for C supports arguments -Wstrict-prototypes: YES
python3.10-pygobject> Compiler for C supports arguments -Wswitch-default: YES
python3.10-pygobject> Compiler for C supports arguments -Wundef: YES
python3.10-pygobject> Compiler for C supports arguments -Wunused-but-set-variable: YES
python3.10-pygobject> Compiler for C supports arguments -Wwrite-strings: YES
python3.10-pygobject> Compiler for C supports arguments -Wno-incompatible-pointer-types-discards-qualifiers: NO
python3.10-pygobject> Compiler for C supports arguments -Wno-missing-field-initializers: YES
python3.10-pygobject> Compiler for C supports arguments -Wno-unused-parameter: YES
python3.10-pygobject> Compiler for C supports arguments -Wno-discarded-qualifiers: YES
python3.10-pygobject> Compiler for C supports arguments -Wno-sign-conversion: YES
python3.10-pygobject> Compiler for C supports arguments -Wno-cast-function-type: YES
python3.10-pygobject> Compiler for C supports arguments -Wno-int-conversion: YES
python3.10-pygobject> Compiler for C supports arguments -fno-strict-aliasing: YES
python3.10-pygobject> Compiler for C supports arguments -fvisibility=hidden: YES
python3.10-pygobject> Configuring config.h using configuration
python3.10-pygobject> Configuring pygobject-3.0.pc using configuration
python3.10-pygobject> Configuring PyGObject-3.42.1.egg-info using configuration
python3.10-pygobject> Compiler for C supports arguments -fvisibility=hidden: YES (cached)
python3.10-pygobject> Dependency gobject-introspection-1.0 found: YES 1.72.0 (cached)
python3.10-pygobject> Dependency gobject-introspection-1.0 found: YES 1.72.0 (cached)
python3.10-pygobject> Program g-ir-scanner found: YES (/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/bin/g-ir-scanner)
python3.10-pygobject> Dependency gobject-introspection-1.0 found: YES 1.72.0 (cached)
python3.10-pygobject> Program g-ir-compiler found: YES (/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/bin/g-ir-compiler)
python3.10-pygobject> Program glib-compile-schemas found: YES (/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/bin/glib-compile-schemas)
python3.10-pygobject> Build targets in project: 10
python3.10-pygobject> NOTICE: Future-deprecated features used:
python3.10-pygobject>  * 0.56.0: {'Dependency.get_pkgconfig_variable'}
python3.10-pygobject> pygobject 3.42.1
python3.10-pygobject>   User defined options
python3.10-pygobject>     auto_features: enabled
python3.10-pygobject>     bindir       : /nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/bin
python3.10-pygobject>     buildtype    : plain
python3.10-pygobject>     includedir   : /nix/store/51lbfjxhv83cfjf6jlqa517c2a23qqwl-python3.10-pygobject-3.42.1-dev/include
python3.10-pygobject>     infodir      : /nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/share/info
python3.10-pygobject>     libdir       : /nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/lib
python3.10-pygobject>     libexecdir   : /nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/libexec
python3.10-pygobject>     localedir    : /nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/share/locale
python3.10-pygobject>     mandir       : /nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/share/man
python3.10-pygobject>     prefix       : /nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1
python3.10-pygobject>     sbindir      : /nix/store/56bhf8skd38mbc9cvfsb14c6jcr0biai-python3.10-pygobject-3.42.1/sbin
python3.10-pygobject>     wrap_mode    : nodownload
python3.10-pygobject> Found ninja-1.10.2 at /nix/store/92wh0gsbi4lqhvv112zmjdnhknczq757-ninja-1.10.2/bin/ninja
python3.10-pygobject> meson: enabled parallel building
python3.10-pygobject> building
python3.10-pygobject> build flags: -j12 -l12
python3.10-pygobject> [1/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pyginterface.c.o
python3.10-pygobject> [2/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygpointer.c.o
python3.10-pygobject> [3/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-struct.c.o
python3.10-pygobject> [4/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygboxed.c.o
python3.10-pygobject> [5/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygoptiongroup.c.o
python3.10-pygobject> [6/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygoptioncontext.c.o
python3.10-pygobject> [7/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygenum.c.o
python3.10-pygobject> [8/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygflags.c.o
python3.10-pygobject> [9/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygparamspec.c.o
python3.10-pygobject> [10/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-argument.c.o
python3.10-pygobject> [11/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-type.c.o
python3.10-pygobject> [12/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-foreign.c.o
python3.10-pygobject> [13/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygspawn.c.o
python3.10-pygobject> [14/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-source.c.o
python3.10-pygobject> [15/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-repository.c.o
python3.10-pygobject> [16/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-boxed.c.o
python3.10-pygobject> [17/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-resulttuple.c.o
python3.10-pygobject> [18/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-error.c.o
python3.10-pygobject> [19/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-util.c.o
python3.10-pygobject> [20/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-ccallback.c.o
python3.10-pygobject> [21/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygobject-object.c.o
python3.10-pygobject> [22/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-property.c.o
python3.10-pygobject> [23/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-array.c.o
python3.10-pygobject> [24/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-signal-closure.c.o
python3.10-pygobject> [25/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-closure.c.o
python3.10-pygobject> ../gi/pygi-closure.c: In function ‘_pygi_invoke_closure_free’:
python3.10-pygobject> ../gi/pygi-closure.c:637:5: warning: ‘g_callable_info_free_closure’ is deprecated: Use 'g_callable_info_destroy_closure' instead [-Wdeprecated-declarations]
python3.10-pygobject>   637 |     g_callable_info_free_closure (invoke_closure->info,
python3.10-pygobject>       |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
python3.10-pygobject> In file included from ../gi/pygi-closure.h:22,
python3.10-pygobject>                  from ../gi/pygi-closure.c:20:
python3.10-pygobject> /nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/include/gobject-introspection-1.0/girffi.h:106:15: note: declared here
python3.10-pygobject>   106 | void          g_callable_info_free_closure        (GICallableInfo       *callable_info,
python3.10-pygobject>       |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
python3.10-pygobject> ../gi/pygi-closure.c: In function ‘_pygi_make_native_closure’:
python3.10-pygobject> ../gi/pygi-closure.c:676:9: warning: ‘g_callable_info_prepare_closure’ is deprecated: Use 'g_callable_info_create_closure' instead [-Wdeprecated-declarations]
python3.10-pygobject>   676 |         g_callable_info_prepare_closure (info, &closure->cif, _pygi_closure_handle,
python3.10-pygobject>       |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
python3.10-pygobject> In file included from ../gi/pygi-closure.h:22,
python3.10-pygobject>                  from ../gi/pygi-closure.c:20:
python3.10-pygobject> /nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/include/gobject-introspection-1.0/girffi.h:100:15: note: declared here
python3.10-pygobject>   100 | ffi_closure * g_callable_info_prepare_closure     (GICallableInfo       *callable_info,
python3.10-pygobject>       |               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
python3.10-pygobject> [26/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/gimodule.c.o
python3.10-pygobject> [27/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-cache.c.o
python3.10-pygobject> [28/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-invoke.c.o
python3.10-pygobject> [29/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-marshal-cleanup.c.o
python3.10-pygobject> [30/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-basictype.c.o
python3.10-pygobject> [31/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-list.c.o
python3.10-pygobject> [32/56] Compiling C object gi/_gi_cairo.cpython-310-x86_64-linux-gnu.so.p/pygi-foreign-cairo.c.o
python3.10-pygobject> [33/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-object.c.o
python3.10-pygobject> [34/56] Compiling C object tests/libgimarshallingtests.so.p/gimarshallingtestsextra.c.o
python3.10-pygobject> [35/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-enum-marshal.c.o
python3.10-pygobject> [36/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-info.c.o
python3.10-pygobject> [37/56] Generating tests/gsettings-compile-tests with a custom command
python3.10-pygobject> [38/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-struct-marshal.c.o
python3.10-pygobject> [39/56] Linking target gi/_gi_cairo.cpython-310-x86_64-linux-gnu.so
python3.10-pygobject> [40/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-hashtable.c.o
python3.10-pygobject> [41/56] Compiling C object gi/_gi.cpython-310-x86_64-linux-gnu.so.p/pygi-value.c.o
python3.10-pygobject> [42/56] Compiling C object tests/testhelper.cpython-310-x86_64-linux-gnu.so.p/test-floating.c.o
python3.10-pygobject> [43/56] Compiling C object tests/testhelper.cpython-310-x86_64-linux-gnu.so.p/test-thread.c.o
python3.10-pygobject> [44/56] Compiling C object tests/testhelper.cpython-310-x86_64-linux-gnu.so.p/test-unknown.c.o
python3.10-pygobject> [45/56] Compiling C object tests/libregress.so.p/regressextra.c.o
python3.10-pygobject> [46/56] Linking target gi/_gi.cpython-310-x86_64-linux-gnu.so
python3.10-pygobject> [47/56] Compiling C object tests/testhelper.cpython-310-x86_64-linux-gnu.so.p/testhelpermodule.c.o
python3.10-pygobject> [48/56] Linking target tests/testhelper.cpython-310-x86_64-linux-gnu.so
python3.10-pygobject> [49/56] Compiling C object tests/libregress.so.p/_nix_store_ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev_share_gobject-introspection-1.0_tests_regress.c.o
python3.10-pygobject> [50/56] Linking target tests/libregress.so
python3.10-pygobject> [51/56] Compiling C object tests/libgimarshallingtests.so.p/_nix_store_ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev_share_gobject-introspection-1.0_tests_gimarshallingtests.c.o
python3.10-pygobject> [52/56] Linking target tests/libgimarshallingtests.so
python3.10-pygobject> [53/56] Generating tests/Regress-1.0.gir with a custom command
python3.10-pygobject> FAILED: tests/Regress-1.0.gir
python3.10-pygobject> /nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/bin/g-ir-scanner --no-libtool --namespace=Regress --nsversion=1.0 --warn-all --output tests/Regress-1.0.gir --quiet -I/build/pygobject-3.42.1/tests -I/build/pygobject-3.42.1/build/tests -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests --filelist=/build/pygobject-3.42.1/build/tests/libregress.so.p/Regress_1.0_gir_filelist --include=Gio-2.0 --include=cairo-1.0 --cflags-begin -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests -I/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/include/glib-2.0 -I/nix/store/38ychklifhkvfjzgqr1i97916cmiwdhj-glib-2.72.3/lib/glib-2.0/include -I/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/include -I/nix/store/2khaf02vcxp2x022bd6hqa49jxs6i2s8-cairo-1.16.0-dev/include/cairo -I/nix/store/h77r89j4rwap9gha7x8ymg18vggwrahd-freetype-2.12.1-dev/include/freetype2 -I/nix/store/h77r89j4rwap9gha7x8ymg18vggwrahd-freetype-2.12.1-dev/include -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gir-1.0 -L/build/pygobject-3.42.1/build/tests --library regress -L/nix/store/38ychklifhkvfjzgqr1i97916cmiwdhj-glib-2.72.3/lib --extra-library=glib-2.0 --extra-library=gobject-2.0 --extra-library=gio-2.0 --extra-library=gmodule-2.0 -L/nix/store/xgr8zb2sj6g30qfhk7p7mv0ygxck6z8i-cairo-1.16.0/lib --extra-library=cairo --extra-library=cairo-gobject -L/nix/store/c0s8mhrza2jifrf405f3nj2c1bz1yxv6-gobject-introspection-wrapped-1.72.0/lib --extra-library=girepository-1.0 --sources-top-dirs /build/pygobject-3.42.1/subprojects/ --sources-top-dirs /build/pygobject-3.42.1/build/subprojects/
python3.10-pygobject> qemu-riscv64: /build/pygobject-3.42.1/build/tmp-introspectbhse0n89/Regress-1.0: Invalid ELF image for this architecture
python3.10-pygobject> Command '['/nix/store/bbmwxr4hf2m2x592y07fvk2rwyxffdsw-qemu-7.0.0/bin/qemu-riscv64', '/build/pygobject-3.42.1/build/tmp-introspectbhse0n89/Regress-1.0', '--introspect-dump=/build/pygobject-3.42.1/build/tmp-introspectbhse0n89/functions.txt,/build/pygobject-3.42.1/build/tmp-introspectbhse0n89/dump.xml']' returned non-zero exit status 255.
python3.10-pygobject> [54/56] Generating tests/GIMarshallingTests-1.0.gir with a custom command
python3.10-pygobject> FAILED: tests/GIMarshallingTests-1.0.gir
python3.10-pygobject> /nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/bin/g-ir-scanner --no-libtool --namespace=GIMarshallingTests --nsversion=1.0 --warn-all --output tests/GIMarshallingTests-1.0.gir --quiet -I/build/pygobject-3.42.1/tests -I/build/pygobject-3.42.1/build/tests -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests --filelist=/build/pygobject-3.42.1/build/tests/libgimarshallingtests.so.p/GIMarshallingTests_1.0_gir_filelist --include=Gio-2.0 --symbol-prefix=gi_marshalling_tests --cflags-begin -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests -I/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/include/glib-2.0 -I/nix/store/38ychklifhkvfjzgqr1i97916cmiwdhj-glib-2.72.3/lib/glib-2.0/include -I/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/include -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gir-1.0 -L/build/pygobject-3.42.1/build/tests --library gimarshallingtests -L/nix/store/38ychklifhkvfjzgqr1i97916cmiwdhj-glib-2.72.3/lib --extra-library=glib-2.0 --extra-library=gobject-2.0 --extra-library=gio-2.0 --extra-library=gmodule-2.0 -L/nix/store/c0s8mhrza2jifrf405f3nj2c1bz1yxv6-gobject-introspection-wrapped-1.72.0/lib --extra-library=girepository-1.0 --sources-top-dirs /build/pygobject-3.42.1/subprojects/ --sources-top-dirs /build/pygobject-3.42.1/build/subprojects/
python3.10-pygobject> qemu-riscv64: /build/pygobject-3.42.1/build/tmp-introspect3m8k61pz/GIMarshallingTests-1.0: Invalid ELF image for this architecture
python3.10-pygobject> Command '['/nix/store/bbmwxr4hf2m2x592y07fvk2rwyxffdsw-qemu-7.0.0/bin/qemu-riscv64', '/build/pygobject-3.42.1/build/tmp-introspect3m8k61pz/GIMarshallingTests-1.0', '--introspect-dump=/build/pygobject-3.42.1/build/tmp-introspect3m8k61pz/functions.txt,/build/pygobject-3.42.1/build/tmp-introspect3m8k61pz/dump.xml']' returned non-zero exit status 255.
python3.10-pygobject> ninja: build stopped: subcommand failed.
error: builder for '/nix/store/mlc9w4g3w26jf445kpzhgjg4y2miavzn-python3.10-pygobject-3.42.1.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED: tests/Regress-1.0.gir
       > /nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/bin/g-ir-scanner --no-libtool --namespace=Regress --nsversion=1.0 --warn-all --output tests/Regress-1.0.gir --quiet -I/build/pygobject-3.42.1/tests -I/build/pygobject-3.42.1/build/tests -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests --filelist=/build/pygobject-3.42.1/build/tests/libregress.so.p/Regress_1.0_gir_filelist --include=Gio-2.0 --include=cairo-1.0 --cflags-begin -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests -I/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/include/glib-2.0 -I/nix/store/38ychklifhkvfjzgqr1i97916cmiwdhj-glib-2.72.3/lib/glib-2.0/include -I/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/include -I/nix/store/2khaf02vcxp2x022bd6hqa49jxs6i2s8-cairo-1.16.0-dev/include/cairo -I/nix/store/h77r89j4rwap9gha7x8ymg18vggwrahd-freetype-2.12.1-dev/include/freetype2 -I/nix/store/h77r89j4rwap9gha7x8ymg18vggwrahd-freetype-2.12.1-dev/include -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gir-1.0 -L/build/pygobject-3.42.1/build/tests --library regress -L/nix/store/38ychklifhkvfjzgqr1i97916cmiwdhj-glib-2.72.3/lib --extra-library=glib-2.0 --extra-library=gobject-2.0 --extra-library=gio-2.0 --extra-library=gmodule-2.0 -L/nix/store/xgr8zb2sj6g30qfhk7p7mv0ygxck6z8i-cairo-1.16.0/lib --extra-library=cairo --extra-library=cairo-gobject -L/nix/store/c0s8mhrza2jifrf405f3nj2c1bz1yxv6-gobject-introspection-wrapped-1.72.0/lib --extra-library=girepository-1.0 --sources-top-dirs /build/pygobject-3.42.1/subprojects/ --sources-top-dirs /build/pygobject-3.42.1/build/subprojects/
       > qemu-riscv64: /build/pygobject-3.42.1/build/tmp-introspectbhse0n89/Regress-1.0: Invalid ELF image for this architecture
       > Command '['/nix/store/bbmwxr4hf2m2x592y07fvk2rwyxffdsw-qemu-7.0.0/bin/qemu-riscv64', '/build/pygobject-3.42.1/build/tmp-introspectbhse0n89/Regress-1.0', '--introspect-dump=/build/pygobject-3.42.1/build/tmp-introspectbhse0n89/functions.txt,/build/pygobject-3.42.1/build/tmp-introspectbhse0n89/dump.xml']' returned non-zero exit status 255.
       > [54/56] Generating tests/GIMarshallingTests-1.0.gir with a custom command
       > FAILED: tests/GIMarshallingTests-1.0.gir
       > /nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/bin/g-ir-scanner --no-libtool --namespace=GIMarshallingTests --nsversion=1.0 --warn-all --output tests/GIMarshallingTests-1.0.gir --quiet -I/build/pygobject-3.42.1/tests -I/build/pygobject-3.42.1/build/tests -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests --filelist=/build/pygobject-3.42.1/build/tests/libgimarshallingtests.so.p/GIMarshallingTests_1.0_gir_filelist --include=Gio-2.0 --symbol-prefix=gi_marshalling_tests --cflags-begin -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gobject-introspection-1.0/tests -I/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/include/glib-2.0 -I/nix/store/38ychklifhkvfjzgqr1i97916cmiwdhj-glib-2.72.3/lib/glib-2.0/include -I/nix/store/va7sw50lfrpjriam6x9llbg47zn18n3v-glib-2.72.3-dev/include -I/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/ixmcyhpnjn0mrcrnnz7ing8s7aiv95gs-gobject-introspection-wrapped-1.72.0-dev/share/gir-1.0 -L/build/pygobject-3.42.1/build/tests --library gimarshallingtests -L/nix/store/38ychklifhkvfjzgqr1i97916cmiwdhj-glib-2.72.3/lib --extra-library=glib-2.0 --extra-library=gobject-2.0 --extra-library=gio-2.0 --extra-library=gmodule-2.0 -L/nix/store/c0s8mhrza2jifrf405f3nj2c1bz1yxv6-gobject-introspection-wrapped-1.72.0/lib --extra-library=girepository-1.0 --sources-top-dirs /build/pygobject-3.42.1/subprojects/ --sources-top-dirs /build/pygobject-3.42.1/build/subprojects/
       > qemu-riscv64: /build/pygobject-3.42.1/build/tmp-introspect3m8k61pz/GIMarshallingTests-1.0: Invalid ELF image for this architecture
       > Command '['/nix/store/bbmwxr4hf2m2x592y07fvk2rwyxffdsw-qemu-7.0.0/bin/qemu-riscv64', '/build/pygobject-3.42.1/build/tmp-introspect3m8k61pz/GIMarshallingTests-1.0', '--introspect-dump=/build/pygobject-3.42.1/build/tmp-introspect3m8k61pz/functions.txt,/build/pygobject-3.42.1/build/tmp-introspect3m8k61pz/dump.xml']' returned non-zero exit status 255.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/mlc9w4g3w26jf445kpzhgjg4y2miavzn-python3.10-pygobject-3.42.1.drv'.

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182735
