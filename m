From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: 16.0.1 -> 17.0.1 on Darwin
Date: Tue, 23 Nov 2021 01:08:03 +0000
Message-ID: <147069.c976080119@nixpkgs.nixlore.dev>
In-Reply-To: <147069@nixpkgs.nixlore.dev>
References: <147069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147069#issuecomment-976080119
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of nixpkgs-review on x86_64-darwin:
```
11 packages marked as broken and skipped:
octave-jit octavePackages.dicom octavePackages.fem-fenics octavePackages.vibes octavePackages.vrml openfire picolisp plm python38Packages.skein python39Packages.skein shattered-pixel-dungeon

17 packages failed to build:
dcs emscriptenPackages.json_c emscriptenPackages.libxml2 emscriptenPackages.xmlmirror emscriptenPackages.zlib librsb octavePackages.gsl octavePackages.level-set octavePackages.ocl octavePackages.sparsersb octavePackages.strings octavePackages.tisean octavePackages.video python38Packages.hydra scenic-view sumo welkin
```
I'm not even sure if these are due to this change.

Errors
```
error: builder for '/nix/store/80r752dv2qfwm8alnajn1n5a4mdmghaf-scenic-view-11.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
       >
       > See https://docs.gradle.org/7.3/userguide/command_line_interface.html#sec:command_line_warnings
       >
       > BUILD FAILED in 36s
       > 
       > 
       > <-------------> 7% EXECUTING [29s]> IDLE1 actionable task: 1 executed
       > 
       > <-------------> 0% WAITING> IDLE
       For full logs, run 'nix log /nix/store/80r752dv2qfwm8alnajn1n5a4mdmghaf-scenic-view-11.0.2.drv'.
error: builder for '/nix/store/asw2fi3ydm9bh88bdjiwkwwddmrf9b5r-welkin-r9638.drv' failed with exit code 1;
       last 1 log lines:
       > exporting http://simile.mit.edu/repository/welkin (r9638) into /nix/store/7gxbmkqddwd547cgk92d4535c903iy00-welkin-r9638
       For full logs, run 'nix log /nix/store/asw2fi3ydm9bh88bdjiwkwwddmrf9b5r-welkin-r9638.drv'.
error: 1 dependencies of derivation '/nix/store/c3lvgwgxdp8l02a23fi02gf302p0v78w-welkin-1.1.drv' failed to build
error: builder for '/nix/store/7iryryjsqlvzxnsf33aq8gynpcihjf36-dcs-unstable-2021-04-07.drv' failed with exit code 1;
       last 10 log lines:
       > github.com/Debian/dcs/internal/rpctest
       > github.com/Debian/dcs/internal/proto/sourcebackendpb
       > github.com/grpc-ecosystem/go-grpc-middleware
       > github.com/grpc-ecosystem/go-grpc-middleware/tags
       > github.com/Debian/dcs/internal/proto/dcspb
       > google.golang.org/grpc/reflection
       > github.com/grpc-ecosystem/go-grpc-middleware/tracing/opentracing
       > github.com/Debian/dcs/grpcutil
       > github.com/Debian/dcs/cmd/dcs-web/common
       > github.com/Debian/dcs/internal/apikeys
       For full logs, run 'nix log /nix/store/7iryryjsqlvzxnsf33aq8gynpcihjf36-dcs-unstable-2021-04-07.drv'.
error: builder for '/nix/store/zi4rwwln0ycb02a82lw0cww999li1kmp-python3.8-hydra-1.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > tests/test_core_utils.py: 1 warning
       >   /private/tmp/nix-build-python3.8-hydra-1.1.1.drv-0/source/hydra/_internal/core_plugins/importlib_resources_config_source.py:66: DeprecationWarning: is_resource is deprecated. Use files() instead. Refer to https://importlib-resources.readthedocs.io/en/latest/using.html#migrating-from-legacy for migration advice.
       >     ret = resources.is_resource(self.path, "__init__.py")  # type:ignore
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_examples/test_advanced_config_search_path.py::test_config_search_path[args0-expected0-None]
       > FAILED tests/test_examples/test_advanced_config_search_path.py::test_config_search_path[args1-expected1-None]
       > FAILED tests/test_examples/test_advanced_config_search_path.py::test_config_search_path[args2-expected2-Could not find 'dataset/imagenet']
       > = 3 failed, 1942 passed, 120 skipped, 3 deselected, 1 xfailed, 81 warnings in 607.85s (0:10:07) =
       For full logs, run 'nix log /nix/store/zi4rwwln0ycb02a82lw0cww999li1kmp-python3.8-hydra-1.1.1.drv'.
error: builder for '/nix/store/n7r0b69xh2ba1ypapb0qr341q2dqkn1z-zlib-1.2.11.drv' failed with exit code 1;
       last 10 log lines:
       > emcc: warning: generating an executable with an object extension (.dylib).  If you meant to build an object file please use `-c, `-r`, or `-shared` [-Wemcc]
       > rm -f libz.dylib libz.1.dylib
       > ln -s libz.1.2.11.dylib libz.dylib
       > ln -s libz.1.2.11.dylib libz.1.dylib
       > /nix/store/lxfyhjwpj950ar2y2gbpqp0wkbly8gyv-emscripten-2.0.27/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o examplesh example.o -L. libz.1.2.11.dylib
       > emcc: warning: unrecognized file type: `libz.1.2.11.dylib`.  Mapping to `-lz.1.2.11` and hoping for the best [-Wmap-unrecognized-libraries]
       > wasm-ld: error: unknown file type: ./libz.1.2.11.dylib
       > emcc: error: '/nix/store/093p0ad10smp5sbdvim2q4lnyg7i30cc-emscripten-llvm-2.0.27/bin/wasm-ld -o examplesh.wasm example.o -L. ./libz.1.2.11.dylib -L/nix/store/lxfyhjwpj950ar2y2gbpqp0wkbly8gyv-emscripten-2.0.27/share/emscripten/cache/sysroot/lib/wasm32-emscripten -lGL -lal -lhtml5 -lc -lcompiler_rt -lc++-noexcept -lc++abi-noexcept -ldlmalloc -lc_rt_wasm -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr --import-undefined --strip-debug --export-if-defined=main --export-if-defined=stackSave --export-if-defined=stackRestore --export-if-defined=stackAlloc --export-if-defined=__wasm_call_ctors --export-if-defined=__errno_location --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-table -z stack-size=5242880 --initial-memory=16777216 --no-entry --max-memory=16777216 --global-base=1024' failed (returned 1)
       > make: *** [Makefile:295: examplesh] Error 1
       > emmake: error: 'make' failed (returned 2)
       For full logs, run 'nix log /nix/store/n7r0b69xh2ba1ypapb0qr341q2dqkn1z-zlib-1.2.11.drv'.
error: 1 dependencies of derivation '/nix/store/2w0dkyshj6vqsj57z21wqr44vzyshl3r-emscripten-json-c-0.15.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hxda9b7ih89nzr94jmnqz51v1yy9ip2q-emscripten-libxml2-2.9.12.drv' failed to build
error: 3 dependencies of derivation '/nix/store/5ixg8kjvpi068111q45ahagbdb8fak8l-emscripten-xmlmirror-unstable-2016-06-05.drv' failed to build
error: builder for '/nix/store/lrcxpi9xg0fl6hjfhlljxl2j6m7bkz7j-fox-1.6.57.drv' failed with exit code 2;
       last 10 log lines:
       >   "_MPSignalSemaphore", referenced from:
       >       FX::FXSemaphore::post() in FXThread.o
       >   "_MPWaitOnSemaphore", referenced from:
       >       FX::FXSemaphore::wait() in FXThread.o
       >       FX::FXSemaphore::trywait() in FXThread.o
       > ld: symbol(s) not found for architecture x86_64
       > clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[1]: *** [Makefile:959: libFOX-1.6.la] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-fox-1.6.57.drv-1/fox-1.6.57/src'
       > make: *** [Makefile:495: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/lrcxpi9xg0fl6hjfhlljxl2j6m7bkz7j-fox-1.6.57.drv'.
error: builder for '/nix/store/lg6lz16fpflwf2wyn76w7d8ga32is3wr-octave-6.4.0-strings-1.2.0.drv' failed with exit code 1;
       last 10 log lines:
       >   "_pcre_get_substring_list", referenced from:
       >       Fpcregexp(octave_value_list const&, int) in oct-TmMXv9.o
       > ld: symbol(s) not found for architecture x86_64
       > clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [Makefile:11: pcregexp.oct] Error 1
       > error: structure has no member 'dir'
       > error: called from
       >     configure_make at line 108 column 9
       >     build at line 79 column 7
       >     pkg at line 685 column 7
       For full logs, run 'nix log /nix/store/lg6lz16fpflwf2wyn76w7d8ga32is3wr-octave-6.4.0-strings-1.2.0.drv'.
error: builder for '/nix/store/n4cclz26ihad4jb2qjn6r9dnnvk3jmx2-octave-6.4.0-video-2.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/5yhvsb4xhlyyr532xybmqz2ylybl4y57-octave-6.4.0/include/octave-6.4.0/octave/error.h:478:27: note: previous declaration is here
       > extern OCTINTERP_API void panic (const char *fmt, ...);
       >                           ^
       > 1 error generated.
       > make: *** [Makefile:12: cap_ffmpeg_wrapper.oct] Error 1
       > error: structure has no member 'dir'
       > error: called from
       >     configure_make at line 108 column 9
       >     build at line 79 column 7
       >     pkg at line 685 column 7
       For full logs, run 'nix log /nix/store/n4cclz26ihad4jb2qjn6r9dnnvk3jmx2-octave-6.4.0-video-2.0.0.drv'.
error: builder for '/nix/store/6l86shannw9ksr3hkd77adihykfw448j-octave-6.4.0-ocl-1.1.1.drv' failed with exit code 1;
       last 10 log lines:
       >     VIRTUAL std::string class_name (void) const { return c_name; }      \
       >                                                          ^
       > 36 warnings generated.
       > 36 warnings generated.
       > 36 warnings generated.
       > error: structure has no member 'dir'
       > error: called from
       >     configure_make at line 108 column 9
       >     build at line 79 column 7
       >     pkg at line 685 column 7
       For full logs, run 'nix log /nix/store/6l86shannw9ksr3hkd77adihykfw448j-octave-6.4.0-ocl-1.1.1.drv'.
error: builder for '/nix/store/zqi3bl1i351k4h6yai6xqm3ppdgggijb-octave-6.4.0-gsl-2.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > #define ISREAL(x) ((x).is_real_type ())
       >                    ~~~ ^
       > fatal error: too many errors emitted, stopping now [-ferror-limit=]
       > 20 errors generated.
       > make: *** [Makefile:29: gsl_sf.oct] Error 1
       > error: structure has no member 'dir'
       > error: called from
       >     configure_make at line 108 column 9
       >     build at line 79 column 7
       >     pkg at line 685 column 7
       For full logs, run 'nix log /nix/store/zqi3bl1i351k4h6yai6xqm3ppdgggijb-octave-6.4.0-gsl-2.1.1.drv'.
error: builder for '/nix/store/x8qdjn847c6lygs84khyca7iqx374zk4-octave-6.4.0-tisean-0.2.3.drv' failed with exit code 1;
       last 10 log lines:
       > #      define OCTAVE_DEPRECATED(ver, msg) __attribute__ ((__deprecated__))
       >                                                           ^
       > 3 warnings generated.
       > 1 warning generated.
       > 3 warnings generated.
       > error: structure has no member 'dir'
       > error: called from
       >     configure_make at line 108 column 9
       >     build at line 79 column 7
       >     pkg at line 685 column 7
       For full logs, run 'nix log /nix/store/x8qdjn847c6lygs84khyca7iqx374zk4-octave-6.4.0-tisean-0.2.3.drv'.
error: builder for '/nix/store/wh2hplyzg5dk1gdla38d57anbh0rppkp-librsb-1.2.0.9.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from ./rsb_test_matops.h:78:
       > ./rsb_common.h:56:10: fatal error: 'omp.h' file not found
       > #include <omp.h>
       >          ^~~~~~~
       > 1 error generated.
       > make[2]: *** [Makefile:1864: rsbench-rsbench.o] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-librsb-1.2.0.9.drv-0/librsb-1.2.0.9'
       > make[1]: *** [Makefile:2078: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-librsb-1.2.0.9.drv-0/librsb-1.2.0.9'
       > make: *** [Makefile:969: all] Error 2
       For full logs, run 'nix log /nix/store/wh2hplyzg5dk1gdla38d57anbh0rppkp-librsb-1.2.0.9.drv'.
error: 1 dependencies of derivation '/nix/store/ialf2v9ydyl338nissm2qh25lcsa3ln8-octave-6.4.0-sparsersb-1.0.9.drv' failed to build
error: builder for '/nix/store/y89lgivbzzxf0vmgi3afi1g6xakc41lk-octave-6.4.0-level-set-2019-04-13.drv' failed with exit code 2;
       last 10 log lines:
       > patching sources
       > building
       > tar (child): /build/level-set-2019-04-13.tar.gz: Cannot open: No such file or directory
       > tar (child): Error is not recoverable: exiting now
       > level-set/
       > level-set/CITATION
       > level-set/COPYING
       > tar: /build/level-set-2019-04-13.tar.gz: Cannot write: Broken pipe
       > tar: Child returned status 2
       > tar: Error is not recoverable: exiting now
       For full logs, run 'nix log /nix/store/y89lgivbzzxf0vmgi3afi1g6xakc41lk-octave-6.4.0-level-set-2019-04-13.drv'.
error: 1 dependencies of derivation '/nix/store/zkyg0wdb4rxj7zl00pxy4g5dsli3i9i4-sumo-1.9.2.drv' failed to build
error: 17 dependencies of derivation '/nix/store/pkqxkfni27lwglskja0sw738n235ja85-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xqis3q08mzhylblg59vc54pg5k4mlzn8-review-shell.drv' failed to build
```
