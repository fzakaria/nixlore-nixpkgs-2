From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lint-staged: init at 13.0.3
Date: Fri, 18 Nov 2022 17:17:02 +0000
Message-ID: <201549.c1320306560@nixpkgs.nixlore.dev>
In-Reply-To: <201549@nixpkgs.nixlore.dev>
References: <201549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201549#issuecomment-1320306560
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `x86_64-darwin` build is hanging while trying to build `llvm-11.1.0`:

```console
...
[ 53%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/SILowerControlFlow.cpp.o
building of '/nix/store/j72dsvdipj95bpi46j0vd7zpwa95hysv-llvm-11.1.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hb2ja2irh6f8jfjncb4782psbs51z2j2-cctools-binutils-darwin-973.0.1.drv': 1 dependencies couldn't be built
...
```

`aarch64-darwin` seems a bit more vague to me:

```console
...
  c++ -o /private/tmp/nix-build-nodejs-18.12.1.drv-0/node-v18.12.1/out/Release/obj.host/v8_base_without_compiler/deps/v8/src/codegen/assembler.o ../deps/v8/src/codegen/assembler.cc '-D_GLIBCXX_USE_CXX11_ABI=1' '-DNODE_OPENSSL_CONF_NAME=nodejs_conf' '-DV8_GYP_BUILD' '-DV8_TYPED_ARRAY_MAX_SIZE_IN_HEAP=64' '-D_DARWIN_USE_64_BIT_INODE=1' '-DV8_TARGET_ARCH_ARM64' '-DV8_HAVE_TARGET_OS' '-DV8_TARGET_OS_MACOS' '-DV8_EMBEDDER_STRING="-node.12"' '-DENABLE_DISASSEMBLER' '-DV8_PROMISE_INTERNAL_FIELD_COUNT=1' '-DOBJECT_PRINT' '-DV8_INTL_SUPPORT' '-DV8_ATOMIC_OBJECT_FIELD_WRITES' '-DV8_ENABLE_LAZY_SOURCE_POSITIONS' '-DV8_USE_SIPHASH' '-DV8_SHARED_RO_HEAP' '-DV8_WIN64_UNWINDING_INFO' '-DV8_ENABLE_REGEXP_INTERPRETER_THREADED_DISPATCH' '-DV8_SNAPSHOT_COMPRESSION' '-DV8_ENABLE_WEBASSEMBLY' '-DV8_ENABLE_JAVASCRIPT_PROMISE_HOOKS' '-DV8_ALLOCATION_FOLDING' '-DV8_ALLOCATION_SITE_TRACKING' '-DV8_SCRIPTORMODULE_LEGACY_LIFETIME' '-DV8_ADVANCED_BIGINT_ALGORITHMS' '-DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_STATIC' -I/nix/store/h2dyr6yhym9hlfn9vhirqyy71y1nlsnv-zlib-1.2.13-dev/include -I/nix/store/p5bx0faa7byic5l0hi06pmxvh9d5ixv6-libuv-1.44.2/include -I/nix/store/bij3hx9n4frj37michhc01zr09pl3lip-openssl-3.0.7-dev/include -I/nix/store/s728i9jzghxhyjq7gbb3qwyz7dwfqf17-icu4c-72.1-dev/include -I../deps/v8 -I../deps/v8/include -I/private/tmp/nix-build-nodejs-18.12.1.drv-0/node-v18.12.1/out/Release/obj/gen/inspector-generated-output-root -I../deps/v8/third_party/inspector_protocol -I/private/tmp/nix-build-nodejs-18.12.1.drv-0/node-v18.12.1/out/Release/obj/gen -I/private/tmp/nix-build-nodejs-18.12.1.drv-0/node-v18.12.1/out/Release/obj/gen/generate-bytecode-output-root -I../deps/v8/third_party/zlib -I../deps/v8/third_party/zlib/google  -O3 -gdwarf-2 -fstrict-aliasing -mmacosx-version-min=10.15 -Wall -Wendif-labels -W -Wno-unused-parameter -std=gnu++17 -stdlib=libc++ -fno-rtti -fno-exceptions -fno-strict-aliasing -MMD -MF /private/tmp/nix-build-nodejs-18.12.1.drv-0/node-v18.12.1/out/Release/.deps//private/tmp/nix-build-nodejs-18.12.1.drv-0/node-v18.12.1/out/Release/obj.host/v8_base_without_compiler/deps/v8/src/codegen/assembler.o.d.raw   -c
error: building of '/nix/store/q1l4mxls25k6kzpkn89dfwy44iss1qnz-nodejs-18.12.1.drv!out' from .drv file timed out after 3600 seconds
error: 1 dependencies of derivation '/nix/store/phg38m931y4lnlm3lihf7f8bd4pl088k-npm-install-hook.drv' failed to build
error: 3 dependencies of derivation '/nix/store/7rhy3wd1r0v87vnlpf0aj67wfj539a10-lint-staged-13.0.3.drv' failed to build
```
