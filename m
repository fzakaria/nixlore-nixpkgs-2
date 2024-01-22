From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Mon, 22 Jan 2024 10:03:36 +0000
Message-ID: <256956.c1903646050@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-1903646050
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/282851 should fix the `CLOCK_MONOTONIC` issue, but has to go through staging.

Next error: (`aarch64-darwin`)

```
FAILED: stdlib/public/BackDeployConcurrency/CMakeFiles/swift_Concurrency-macosx-arm64.dir/TaskStatus.cpp.o
/private/tmp/nix-build-swift-5.9.2.drv-0/build/llvm/bin/clang++ -DGTEST_HAS_RTTI=0 -DSWIFT_CONCURRENCY_BACK_DEPLOYMENT -DSWIFT_INLINE_NAMESPACE=__runtime -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -Dswift_Concurre
ncy_macosx_arm64_EXPORTS -I/tmp/nix-build-swift-5.9.2.drv-0/build/swift-concurrency-backdeploy/stdlib/public/BackDeployConcurrency -I/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency -I/private/tmp/nix-build-swi
ft-5.9.2.drv-0/src/swift/stdlib/include -I/private/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/SwiftShims -I/tmp/nix-build-swift-5.9.2.drv-0/build/swift-concurrency-backdeploy/include -I/private/tmp/nix-build-swift-5.9.2.drv-0/s
rc/swift/include -I/tmp/nix-build-swift-5.9.2.drv-0/src/llvm-project/llvm/include -I/tmp/nix-build-swift-5.9.2.drv-0/build/llvm/include -fPIC -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availability-new -Wall -Wextra -Wn
o-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -Wimplicit-fallthrough -Wcovered-switch-default -Wno-noexcept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wstring-conversion -Wmisleading-
indentation -Wctad-maybe-unsupported -fdiagnostics-color -Werror=switch -Wdocumentation -Wimplicit-fallthrough -Wunreachable-code -Woverloaded-virtual -DOBJC_OLD_DISPATCH_PROTOTYPES=0 -O3 -DNDEBUG -std=c++17 -arch arm64 -isysroot /nix/store
/azbzc5yrfnsf40jf5rx95xnhw27vzl96-SDKs/MacOSX10.15.sdk -fPIC -Werror=gnu -Werror=c++98-compat-extra-semi -Dswift_Concurrency_EXPORTS -fswift-async-fp=never -D__STDC_WANT_LIB_EXT1__=1 -I/private/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdl
ib/include -DSWIFT_TARGET_LIBRARY_NAME=swift_Concurrency -DSWIFT_RUNTIME -DSWIFT_LIB_SUBDIR=\"macosx\" -DSWIFT_ARCH=\"arm64\" -target arm64-apple-macosx10.15 -isysroot /nix/store/azbzc5yrfnsf40jf5rx95xnhw27vzl96-SDKs/MacOSX10.15.sdk -F/nix/
store/azbzc5yrfnsf40jf5rx95xnhw27vzl96-SDKs/MacOSX10.15.sdk/../../../Developer/Library/Frameworks -O2 -g0 -DNDEBUG -DSWIFT_LIBRARY_EVOLUTION=1 -DSWIFT_STDLIB_SUPPORT_BACK_DEPLOYMENT -DSWIFT_ENABLE_REFLECTION -DSWIFT_STDLIB_HAS_DLADDR -DSWIF
T_STDLIB_HAS_DLSYM=1 -DSWIFT_STDLIB_HAS_FILESYSTEM -DSWIFT_STDLIB_HAS_DARWIN_LIBMALLOC=1 -DSWIFT_STDLIB_HAS_ASL -DSWIFT_STDLIB_HAS_STDIN -DSWIFT_STDLIB_HAS_ENVIRON -DSWIFT_STDLIB_HAS_LOCALE -DSWIFT_THREADING_DARWIN -DSWIFT_RUNTIME_OS_VERSIO
NING -DSWIFT_STDLIB_SHORT_MANGLING_LOOKUPS -DSWIFT_STDLIB_ENABLE_VECTOR_TYPES -DSWIFT_STDLIB_HAS_TYPE_PRINTING -DSWIFT_STDLIB_SUPPORTS_BACKTRACE_REPORTING -DSWIFT_STDLIB_ENABLE_UNICODE_DATA -DSWIFT_STDLIB_CONCURRENCY_TRACING  -fno-exception
s -fno-rtti -MD -MT stdlib/public/BackDeployConcurrency/CMakeFiles/swift_Concurrency-macosx-arm64.dir/TaskStatus.cpp.o -MF stdlib/public/BackDeployConcurrency/CMakeFiles/swift_Concurrency-macosx-arm64.dir/TaskStatus.cpp.o.d -o stdlib/public
/BackDeployConcurrency/CMakeFiles/swift_Concurrency-macosx-arm64.dir/TaskStatus.cpp.o -c /tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.cpp
In file included from /tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.cpp:18:
In file included from /tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/CompatibilityOverride.h:21:
In file included from /tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/ConcurrencyRuntime.h:21:
In file included from /tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskGroup.h:26:
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.h:102:26: error: no member named 'Deadline' in 'swift::TaskStatusRecordKind'; did you mean simply 'Deadline'?
      : TaskStatusRecord(TaskStatusRecordKind::Deadline), Deadline(deadline) {}
                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
                         Deadline
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.h:98:16: note: 'Deadline' declared here
  TaskDeadline Deadline;
               ^
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.h:102:9: error: no matching constructor for initialization of 'TaskStatusRecord'
      : TaskStatusRecord(TaskStatusRecordKind::Deadline), Deadline(deadline) {}
        ^                                      ~~~~~~~~
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.h:45:3: note: candidate constructor not viable: no known conversion from 'TaskDeadline' to 'TaskStatusRecordKind' for 1st argument
  TaskStatusRecord(TaskStatusRecordKind kind,
  ^
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.h:51:3: note: candidate constructor not viable: no known conversion from 'TaskDeadline' to 'const TaskStatusRecord' for 1st argument
  TaskStatusRecord(const TaskStatusRecord &) = delete;
  ^
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.h:107:55: error: no member named 'Deadline' in 'swift::TaskStatusRecordKind'
    return record->getKind() == TaskStatusRecordKind::Deadline;
                                ~~~~~~~~~~~~~~~~~~~~~~^
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.cpp:448:30: error: no member named 'Deadline' in 'swift::TaskStatusRecordKind'
  case TaskStatusRecordKind::Deadline:
       ~~~~~~~~~~~~~~~~~~~~~~^
/tmp/nix-build-swift-5.9.2.drv-0/src/swift/stdlib/public/BackDeployConcurrency/TaskStatus.cpp:532:30: error: no member named 'Deadline' in 'swift::TaskStatusRecordKind'
  case TaskStatusRecordKind::Deadline:
       ~~~~~~~~~~~~~~~~~~~~~~^
5 errors generated.
```
