From: "vy-let" <vy-let@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Swift to 5.3
Date: Sun, 13 Sep 2020 21:01:32 +0000
Message-ID: <97859.c691724808@nixpkgs.nixlore.dev>
In-Reply-To: <97859@nixpkgs.nixlore.dev>
References: <97859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97859#issuecomment-691724808
X-GitHub-Login: vy-let
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last night I went ahead and tried updating the sources and patches for Swift 5.2.5, which I have [on this branch](https://github.com/NixOS/nixpkgs/compare/master...vy-let:swift-5-2-5). With that branch, these are the errors I'm currently getting:

```
FAILED: libdispatch-prefix/src/libdispatch-stamp/libdispatch-build libdispatch-prefix/lib/libdispatch.so libdispatch-prefix/lib/dispatch libdispatch-prefix/lib/libBlocksRuntime.so libdispatch-prefix/lib/BlocksRuntime
```

```
FAILED: tests/CMakeFiles/dispatch_overcommit.dir/dispatch_overcommit.c.o
/nix/store/py5250vcyh1nx32xck1s1vxmgz478pk1-clang-wrapper-7.1.0/bin/clang -DDISPATCH_USE_DTRACE=0 -DHAVE_CONFIG_H -D_GNU_SOURCE=1 -Itests -I/build/src/swift-corelibs-libdispatch -I. -I/build/src/swift-corelibs-libdispatch/src -Isrc -I/build/src/swift-corelibs-libdispatch/src/BlocksRuntime -isystem /build/src/swift-corelibs-libdispatch/tests -Wno-unknown-warning-option -Werror=unguarded-availability-new -fno-stack-protector -fPIC -Werror=date-time -Werror=unguarded-availability-new -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wmissing-field-initializers -Wimplicit-fallthrough -Wcovered-switch-default -Wdelete-non-virtual-dtor -Wstring-conversion -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG -fvisibility=hidden -Werror -Wall -Wextra -Warray-bounds-pointer-arithmetic -Wassign-enum -Watomic-properties -Wcomma -Wconditional-uninitialized -Wconversion -Wcovered-switch-default -Wdate-time -Wdeprecated -Wdocumentation -Wdouble-promotion -Wduplicate-enum -Wexpansion-to-defined -Wfloat-equal -Widiomatic-parentheses -Winfinite-recursion -Wmissing-prototypes -Wnewline-eof -Wnullable-to-nonnull-conversion -Wobjc-interface-ivars -Wover-aligned -Wpacked -Wpointer-arith -Wselector -Wshadow -Wshorten-64-to-32 -Wsign-conversion -Wstatic-in-inline -Wsuper-class-method-mismatch -Wswitch -Wunguarded-availability -Wunreachable-code -Wunused -Wno-unknown-warning-option -Wno-trigraphs -Wno-four-char-constants -Wno-disabled-macro-expansion -Wno-pedantic -Wno-bad-function-cast -Wno-c++-compat -Wno-c++98-compat -Wno-c++98-compat-pedantic -Wno-cast-align -Wno-cast-qual -Wno-documentation-unknown-command -Wno-format-nonliteral -Wno-missing-variable-declarations -Wno-old-style-cast -Wno-padded -Wno-reserved-id-macro -Wno-shift-sign-overflow -Wno-undef -Wno-unreachable-code-aggressive -Wno-unused-macros -Wno-used-but-marked-unused -Wno-vla -Wno-error=assign-enum -fblocks -Wno-deprecated-declarations -pthread -std=gnu11 -MD -MT tests/CMakeFiles/dispatch_overcommit.dir/dispatch_overcommit.c.o -MF tests/CMakeFiles/dispatch_overcommit.dir/dispatch_overcommit.c.o.d -o tests/CMakeFiles/dispatch_overcommit.dir/dispatch_overcommit.c.o -c /build/src/swift-corelibs-libdispatch/tests/dispatch_overcommit.c
/build/src/swift-corelibs-libdispatch/tests/dispatch_overcommit.c:51:3: error: ignoring return value of function declared with 'warn_unused_result' attribute [-Werror,-Wunused-result]
                asprintf(&name, "test.overcommit.%d", i);
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/bgvxpx97q789xc8rrginprlvk8p03p93-glibc-2.31-dev/include/bits/stdio2.h:202:3: note: expanded from macro 'asprintf'
  __asprintf_chk (ptr, __USE_FORTIFY_LEVEL - 1, __VA_ARGS__)
  ^~~~~~~~~~~~~~  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```

and

```
FAILED: tests/CMakeFiles/bsdtests.dir/bsdtests.c.o
/nix/store/py5250vcyh1nx32xck1s1vxmgz478pk1-clang-wrapper-7.1.0/bin/clang -DDISPATCH_USE_DTRACE=0 -DHAVE_CONFIG_H -D_GNU_SOURCE=1 -Itests -I/build/src/swift-corelibs-libdispatch/tests -I/build/src/swift-corelibs-libdispatch -I. -Wno-unknown-warning-option -Werror=unguarded-availability-new -fno-stack-protector -fPIC -Werror=date-time -Werror=unguarded-availability-new -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wmissing-field-initializers -Wimplicit-fallthrough -Wcovered-switch-default -Wdelete-non-virtual-dtor -Wstring-conversion -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG -fvisibility=hidden -Werror -Wall -Wextra -Warray-bounds-pointer-arithmetic -Wassign-enum -Watomic-properties -Wcomma -Wconditional-uninitialized -Wconversion -Wcovered-switch-default -Wdate-time -Wdeprecated -Wdocumentation -Wdouble-promotion -Wduplicate-enum -Wexpansion-to-defined -Wfloat-equal -Widiomatic-parentheses -Winfinite-recursion -Wmissing-prototypes -Wnewline-eof -Wnullable-to-nonnull-conversion -Wobjc-interface-ivars -Wover-aligned -Wpacked -Wpointer-arith -Wselector -Wshadow -Wshorten-64-to-32 -Wsign-conversion -Wstatic-in-inline -Wsuper-class-method-mismatch -Wswitch -Wunguarded-availability -Wunreachable-code -Wunused -Wno-unknown-warning-option -Wno-trigraphs -Wno-four-char-constants -Wno-disabled-macro-expansion -Wno-pedantic -Wno-bad-function-cast -Wno-c++-compat -Wno-c++98-compat -Wno-c++98-compat-pedantic -Wno-cast-align -Wno-cast-qual -Wno-documentation-unknown-command -Wno-format-nonliteral -Wno-missing-variable-declarations -Wno-old-style-cast -Wno-padded -Wno-reserved-id-macro -Wno-shift-sign-overflow -Wno-undef -Wno-unreachable-code-aggressive -Wno-unused-macros -Wno-used-but-marked-unused -Wno-vla -Wno-error=assign-enum -std=gnu11 -MD -MT tests/CMakeFiles/bsdtests.dir/bsdtests.c.o -MF tests/CMakeFiles/bsdtests.dir/bsdtests.c.o.d -o tests/CMakeFiles/bsdtests.dir/bsdtests.c.o -c /build/src/swift-corelibs-libdispatch/tests/bsdtests.c
/build/src/swift-corelibs-libdispatch/tests/bsdtests.c:350:2: error: ignoring return value of function declared with 'warn_unused_result' attribute [-Werror,-Wunused-result]
        asprintf(&actual_str, "%d\t%s", actual, actual ? strerror(actual) : "");
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/bgvxpx97q789xc8rrginprlvk8p03p93-glibc-2.31-dev/include/bits/stdio2.h:202:3: note: expanded from macro 'asprintf'
  __asprintf_chk (ptr, __USE_FORTIFY_LEVEL - 1, __VA_ARGS__)
  ^~~~~~~~~~~~~~  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/src/swift-corelibs-libdispatch/tests/bsdtests.c:351:2: error: ignoring return value of function declared with 'warn_unused_result' attribute [-Werror,-Wunused-result]
        asprintf(&expected_str, "%d\t%s", expected, expected ? strerror(expected) : "");
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/bgvxpx97q789xc8rrginprlvk8p03p93-glibc-2.31-dev/include/bits/stdio2.h:202:3: note: expanded from macro 'asprintf'
  __asprintf_chk (ptr, __USE_FORTIFY_LEVEL - 1, __VA_ARGS__)
  ^~~~~~~~~~~~~~  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
2 errors generated.
```

However, I'm not sure what to try at this point.
