From: "execat" <execat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages: update
Date: Sun, 23 Jan 2022 04:46:17 +0000
Message-ID: <155876.c1019413244@nixpkgs.nixlore.dev>
In-Reply-To: <155876@nixpkgs.nixlore.dev>
References: <155876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155876#issuecomment-1019413244
X-GitHub-Login: execat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the ping, but could you share your Nix config for running the command? I couldn't get the dependent gems (`rmagick`, `xml` etc) to pass in this command. This command is run inside the `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` command:
```
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/atm/.cache/nixpkgs-review/rev-d6e42e5cfe6441ad5c9b596c10a85aa46f29f946-5/build.nix
error: builder for '/nix/store/ns58ls125i6nzyq3f4nfc98rfah5pgv8-ruby2.7.5-rmagick-4.2.4.drv' failed with exit code 1;
       last 10 log lines:
       >        from extconf.rb:396:in `<main>'
       >
       > To see why this extension failed to compile, please check the mkmf.log which can be found here:
       >
       >   /nix/store/prbnc59812rzbycyr9kckzrqmszaaxab-ruby2.7.5-rmagick-4.2.4/lib/ruby/gems/2.7.0/extensions/x86_64-darwin-17/2.7.0/rmagick-4.2.4/mkmf.log
       >
       > extconf failed, exit code 1
       >
       > Gem files will remain installed in /nix/store/prbnc59812rzbycyr9kckzrqmszaaxab-ruby2.7.5-rmagick-4.2.4/lib/ruby/gems/2.7.0/gems/rmagick-4.2.4 for inspection.
       > Results logged to /nix/store/prbnc59812rzbycyr9kckzrqmszaaxab-ruby2.7.5-rmagick-4.2.4/lib/ruby/gems/2.7.0/extensions/x86_64-darwin-17/2.7.0/rmagick-4.2.4/gem_make.out
       For full logs, run 'nix log /nix/store/ns58ls125i6nzyq3f4nfc98rfah5pgv8-ruby2.7.5-rmagick-4.2.4.drv'.
error: builder for '/nix/store/n782wpq5iwnl29b45nkk6d0r3d43hq7q-ruby3.0.3-rmagick-4.2.4.drv' failed with exit code 1;
       last 10 log lines:
       >        from extconf.rb:396:in `<main>'
       >
       > To see why this extension failed to compile, please check the mkmf.log which can be found here:
       >
       >   /nix/store/g5xy2k34h6ywigal2j2qq0ri71sj8npg-ruby3.0.3-rmagick-4.2.4/lib/ruby/gems/3.0.0/extensions/x86_64-darwin-17/3.0.0/rmagick-4.2.4/mkmf.log
       >
       > extconf failed, exit code 1
       >
       > Gem files will remain installed in /nix/store/g5xy2k34h6ywigal2j2qq0ri71sj8npg-ruby3.0.3-rmagick-4.2.4/lib/ruby/gems/3.0.0/gems/rmagick-4.2.4 for inspection.
       > Results logged to /nix/store/g5xy2k34h6ywigal2j2qq0ri71sj8npg-ruby3.0.3-rmagick-4.2.4/lib/ruby/gems/3.0.0/extensions/x86_64-darwin-17/3.0.0/rmagick-4.2.4/gem_make.out
       For full logs, run 'nix log /nix/store/n782wpq5iwnl29b45nkk6d0r3d43hq7q-ruby3.0.3-rmagick-4.2.4.drv'.
error: builder for '/nix/store/80ibhy9rvimf7bdd01p967rmgxim7v90-ruby3.1.0-rmagick-4.2.4.drv' failed with exit code 1;
       last 10 log lines:
       >        from extconf.rb:396:in `<main>'
       >
       > To see why this extension failed to compile, please check the mkmf.log which can be found here:
       >
       >   /nix/store/hzp3ggmav65s0i82fm56dlddxjvnh7ay-ruby3.1.0-rmagick-4.2.4/lib/ruby/gems/3.1.0/extensions/x86_64-darwin-17/3.1.0/rmagick-4.2.4/mkmf.log
       >
       > extconf failed, exit code 1
       >
       > Gem files will remain installed in /nix/store/hzp3ggmav65s0i82fm56dlddxjvnh7ay-ruby3.1.0-rmagick-4.2.4/lib/ruby/gems/3.1.0/gems/rmagick-4.2.4 for inspection.
       > Results logged to /nix/store/hzp3ggmav65s0i82fm56dlddxjvnh7ay-ruby3.1.0-rmagick-4.2.4/lib/ruby/gems/3.1.0/extensions/x86_64-darwin-17/3.1.0/rmagick-4.2.4/gem_make.out
       For full logs, run 'nix log /nix/store/80ibhy9rvimf7bdd01p967rmgxim7v90-ruby3.1.0-rmagick-4.2.4.drv'.
error: builder for '/nix/store/kjg6lc4w2ian9zmpjn3c0nxmxxfgcis7-ruby2.7.5-libxml-ruby-3.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/c7xsf60vvdxh4qqa0ydx0zgsv1383l41-libxml2-2.9.12-dev/include/libxml2/libxml/encoding.h:28:10: fatal error: 'iconv.h' file not found
       > #include <iconv.h>
       >          ^~~~~~~~~
       > 1 error generated.
       > make: *** [Makefile:245: libxml.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/wd1df2qrbjpgkpmlgwcq7468sb793b82-ruby2.7.5-libxml-ruby-3.2.2/lib/ruby/gems/2.7.0/gems/libxml-ruby-3.2.2 for inspection.
       > Results logged to /nix/store/wd1df2qrbjpgkpmlgwcq7468sb793b82-ruby2.7.5-libxml-ruby-3.2.2/lib/ruby/gems/2.7.0/extensions/x86_64-darwin-17/2.7.0/libxml-ruby-3.2.2/gem_make.out
       For full logs, run 'nix log /nix/store/kjg6lc4w2ian9zmpjn3c0nxmxxfgcis7-ruby2.7.5-libxml-ruby-3.2.2.drv'.
error: builder for '/nix/store/5w21n63c2higl44wbhh7cjsjzc02lkzy-ruby3.0.3-libxml-ruby-3.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/c7xsf60vvdxh4qqa0ydx0zgsv1383l41-libxml2-2.9.12-dev/include/libxml2/libxml/encoding.h:28:10: fatal error: 'iconv.h' file not found
       > #include <iconv.h>
       >          ^~~~~~~~~
       > 1 error generated.
       > make: *** [Makefile:245: libxml.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/61adkmbsdd018kghl5b8j733gd65blvq-ruby3.0.3-libxml-ruby-3.2.2/lib/ruby/gems/3.0.0/gems/libxml-ruby-3.2.2 for inspection.
       > Results logged to /nix/store/61adkmbsdd018kghl5b8j733gd65blvq-ruby3.0.3-libxml-ruby-3.2.2/lib/ruby/gems/3.0.0/extensions/x86_64-darwin-17/3.0.0/libxml-ruby-3.2.2/gem_make.out
       For full logs, run 'nix log /nix/store/5w21n63c2higl44wbhh7cjsjzc02lkzy-ruby3.0.3-libxml-ruby-3.2.2.drv'.
error: builder for '/nix/store/z8ldmqwgm550npgxpdlx7mxmsvyig4nn-ruby3.1.0-libxml-ruby-3.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/c7xsf60vvdxh4qqa0ydx0zgsv1383l41-libxml2-2.9.12-dev/include/libxml2/libxml/encoding.h:28:10: fatal error: 'iconv.h' file not found
       > #include <iconv.h>
       >          ^~~~~~~~~
       > 1 error generated.
       > make: *** [Makefile:246: libxml.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/ckg5z6z6xn4sl5rki6pdaxq7i5w37sqq-ruby3.1.0-libxml-ruby-3.2.2/lib/ruby/gems/3.1.0/gems/libxml-ruby-3.2.2 for inspection.
       > Results logged to /nix/store/ckg5z6z6xn4sl5rki6pdaxq7i5w37sqq-ruby3.1.0-libxml-ruby-3.2.2/lib/ruby/gems/3.1.0/extensions/x86_64-darwin-17/3.1.0/libxml-ruby-3.2.2/gem_make.out
       For full logs, run 'nix log /nix/store/z8ldmqwgm550npgxpdlx7mxmsvyig4nn-ruby3.1.0-libxml-ruby-3.2.2.drv'.
error: builder for '/nix/store/5c0knyym0ajpxandlcygk4dz5mhf3mnq-v8-9.7.106.18.drv' failed with exit code 1;
       last 10 log lines:
       > [166/3264] CXX obj/v8_libplatform/trace-object.o
       > [167/3264] CXX obj/v8_libplatform/trace-writer.o
       > FAILED: obj/v8_libplatform/trace-writer.o
       > ../../../../../../nix/store/fanf50m95p6848rbiyfvj008czh1iibp-clang-wrapper-11.1.0/bin/clang++ -MMD -MF obj/v8_libplatform/trace-writer.o.d -D_LIBCPP_HAS_NO_ALIGNED_ALLOCATION -DCR_XCODE_VERSION=0941 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0 -D_DEBUG -DDYNAMIC_ANNOTATIONS_ENABLED=1 -DCPPGC_VERIFY_HEAP -DENABLE_DISASSEMBLER -DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64 -DENABLE_GDB_JIT_INTERFACE -DENABLE_MINOR_MC -DOBJECT_PRINT -DVERIFY_HEAP -DV8_TRACE_MAPS -DV8_ENABLE_ALLOCATION_TIMEOUT -DV8_ENABLE_FORCE_SLOW_PATH -DV8_ENABLE_DOUBLE_CONST_STORE_CHECK -DV8_INTL_SUPPORT -DENABLE_HANDLE_ZAPPING -DV8_CODE_COMMENTS -DV8_ENABLE_DEBUG_CODE -DV8_SNAPSHOT_NATIVE_CODE_COUNTERS -DV8_ATOMIC_OBJECT_FIELD_WRITES -DV8_ATOMIC_MARKING_STATE -DV8_ENABLE_LAZY_SOURCE_POSITIONS -DV8_SHARED_RO_HEAP -DV8_WIN64_UNWINDING_INFO -DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH -DV8_SNAPSHOT_COMPRESSION -DV8_SHORT_BUILTIN_CALLS -DV8_ENABLE_SYSTEM_INSTRUMENTATION -DV8_ENABLE_WEBASSEMBLY -DV8_ALLOCATION_FOLDING -DV8_ALLOCATION_SITE_TRACKING -DV8_ADVANCED_BIGINT_ALGORITHMS -DV8_INCLUDE_RECEIVER_IN_ARGC -DV8_ENABLE_CHECKS -DV8_COMPRESS_POINTERS -DV8_COMPRESS_POINTERS_IN_SHARED_CAGE -DV8_31BIT_SMIS_ON_64BIT_ARCH -DV8_DEPRECATION_WARNINGS -DV8_IMMINENT_DEPRECATION_WARNINGS -DCPPGC_CAGED_HEAP -DV8_TARGET_ARCH_X64 -DV8_HAVE_TARGET_OS -DV8_TARGET_OS_MACOSX -DDEBUG -DV8_RUNTIME_CALL_STATS -I../.. -Igen -I../../include -Igen/include -fno-delete-null-pointer-checks -fno-ident -fno-strict-aliasing -fstack-protector-strong -fcolor-diagnostics -fmerge-all-constants -fcrash-diagnostics-dir=../../tools/clang/crashreports -mllvm -instcombine-lower-dbg-declare=0 -arch x86_64 -Wno-builtin-macro-redefined -D__DATE__= -D__TIME__= -D__TIMESTAMP__= -no-canonical-prefixes -Wall -Wextra -Wimplicit-fallthrough -Wunreachable-code-aggressive -Wthread-safety -Wextra-semi -Wunguarded-availability -Wno-missing-field-initializers -Wno-unused-parameter -Wloop-analysis -Wno-unneeded-internal-declaration -fno-omit-frame-pointer -gdwarf-4 -g2 -gdwarf-aranges -Xclang -debug-info-kind=limited -isysroot ../../../../../../nix/store/jan3r9blrfip28sc1kanz9bincc2i9bn-xcodebuild-0.1.2-pre/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk -mmacosx-version-min=10.11.0 -ftrivial-auto-var-init=pattern -Wheader-hygiene -Wstring-conversion -Wtautological-overlap-compare -Wmissing-field-initializers -Wno-shadow -Wunreachable-code -Wshorten-64-to-32 -O3 -fvisibility=default -Wno-undefined-bool-conversion -Wno-tautological-undefined-compare -std=c++14 -fno-trigraphs -Wno-trigraphs -stdlib=libc++ -fno-exceptions -fno-rtti -c ../../src/libplatform/tracing/trace-writer.cc -o obj/v8_libplatform/trace-writer.o
       > In file included from ../../src/libplatform/tracing/trace-writer.cc:14:
       > ../../src/libplatform/tracing/recorder.h:17:10: fatal error: 'os/signpost.h' file not found
       > #include <os/signpost.h>
       >          ^~~~~~~~~~~~~~~
       > 1 error generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/5c0knyym0ajpxandlcygk4dz5mhf3mnq-v8-9.7.106.18.drv'.
error: 1 dependencies of derivation '/nix/store/60dxx2147x6ahsiy6pq3px9g3c7mrcjj-ruby2.7.5-execjs-2.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/inzlwy1ikd746dngzrj2k1q2vk3zn1bg-ruby3.0.3-execjs-2.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6g07w5a216wq1g2qzla8mh8phdpngs34-ruby3.1.0-execjs-2.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xr3cqcr2x7xz917w7i7ahglkzf5qkxcr-ruby2.7.5-coffee-script-2.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6rp0irjgshj32i9k406wk8s99gv8vvjc-ruby3.0.3-coffee-script-2.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bxzakqnpnk2bdabndznyxixsgbrhzils-ruby3.1.0-coffee-script-2.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5iasmza4cli14b4lwk4w8n5q5cwd8x2q-ruby2.7.5-jekyll-coffeescript-1.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q10yb9lrnypxc7nvphwpidhkfm30s8k0-ruby3.0.3-jekyll-coffeescript-1.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iibhf6z109pslwdb64p5wil12h29hgmb-ruby3.1.0-jekyll-coffeescript-1.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4678miml79qh09720s32snd5cnm7zqjs-ruby2.7.5-github-pages-87.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sa3kgdp1a6wh2kz8afq8k40cdqwgwrrh-ruby3.0.3-github-pages-87.drv' failed to build
error: 1 dependencies of derivation '/nix/store/79gr7ddana56853jafp2g1y5p1ff2ifw-ruby3.1.0-github-pages-87.drv' failed to build
error: 9 dependencies of derivation '/nix/store/xxg397g6i7m8gkxxzil3i9xk6478sifi-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c5yq3904pk1hrwpp5l4b36wzk19babnb-review-shell.drv' failed to build
9 packages failed to build:
rubyPackages.github-pages rubyPackages.libxml-ruby rubyPackages.rmagick rubyPackages_3_0.github-pages rubyPackages_3_0.libxml-ruby rubyPackages_3_0.rmagick rubyPackages_3_1.github-pages rubyPackages_3_1.libxml-ruby rubyPackages_3_1.rmagick
```
I ran this command inside a nix-shell that included all these packages:
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;
let
  inherit (lib) optional optionals;
in
mkShell {
  buildInputs = [
    ruby_3_0

    # Additional utilities
    sqlite
    nodejs
    yarn

    # Deps
    libiconv
    libxml2
    libxslt
    zlib
    autoconf
    automake
    cmake
    coreutils
    findutils
    moreutils
    openssh
    pkg-config

    imagemagick7
  ] ++ optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
    CoreFoundation
    CoreServices
  ]);
}
```
