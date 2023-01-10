From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.17 -> 3.1.24
Date: Tue, 10 Jan 2023 14:46:11 +0000
Message-ID: <206005.c1377387775@nixpkgs.nixlore.dev>
In-Reply-To: <206005@nixpkgs.nixlore.dev>
References: <206005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206005#issuecomment-1377387775
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius in the meantime, since you're probably the person to most recently work on bumping this:
> 
> I've been playing a little bit with trying to build on top of this and the llvm-15 branch to see if I can get current emscripten to build. https://github.com/willcohen/nixpkgs/commits/emscripten-llvm-15
> 
> There's a few stricter warnings that need to be disabled, and the patch has to get rebased, but it's mostly working. The main hurdle I'm currently hitting is this:
> 
> ```
> cache:INFO: generating system library: sysroot/lib/wasm32-emscripten/lto/libsockets.a... (this will be cached in "/nix/store/gj96xc8p1cybb4cr1sc72cp19h5qbvxx-emscripten-3.1.29/share/emscripten/cache/sysroot/lib/wasm32-emscripten/lto/libsockets.a" for subsequent builds)
> system_libs:INFO: compiled 21 inputs
> cache:INFO:  - ok
> wasm-ld: error: /nix/store/gj96xc8p1cybb4cr1sc72cp19h5qbvxx-emscripten-3.1.29/share/emscripten/cache/sysroot/lib/wasm32-emscripten/lto/libcompiler_rt.a(stack_limits.o): undefined symbol: __stack_high
> wasm-ld: error: /nix/store/gj96xc8p1cybb4cr1sc72cp19h5qbvxx-emscripten-3.1.29/share/emscripten/cache/sysroot/lib/wasm32-emscripten/lto/libcompiler_rt.a(stack_limits.o): undefined symbol: __stack_low
> emcc: error: '/nix/store/6jdsg3qnvk3h47zilhfm0i7iqwlr4k3n-emscripten-llvm-3.1.29/bin/wasm-ld -o a.out.wasm /private/tmp/nix-build-emscripten-3.1.29.drv-2/emscripten_temp_amja185_/test_0.o -L/nix/store/gj96xc8p1cybb4cr1sc72cp19h5qbvxx-emscripten-3.1.29/share/emscripten/cache/sysroot/lib/wasm32-emscripten/lto /nix/store/gj96xc8p1cybb4cr1sc72cp19h5qbvxx-emscripten-3.1.29/share/emscripten/cache/sysroot/lib/wasm32-emscripten/lto/crt1.o -lGL -lal -lhtml5 -lstandalonewasm -lstubs-debug -lc-debug -ldlmalloc -lcompiler_rt -lc++-noexcept -lc++abi-debug-noexcept -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr --import-undefined --strip-debug --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-if-defined=__start_em_lib_deps --export-if-defined=__stop_em_lib_deps --export-if-defined=__start_em_js --export-if-defined=__stop_em_js --export=emscripten_stack_get_end --export=emscripten_stack_get_free --export=emscripten_stack_get_base --export=emscripten_stack_get_current --export=emscripten_stack_init --export=stackSave --export=stackRestore --export=stackAlloc --export=__errno_location --export-table -z stack-size=65536 --initial-memory=16777216 --max-memory=16777216 --stack-first' failed (returned 1)
> ```
> 
> This looks like it's related to [emscripten-core/emscripten@830fcb8](https://github.com/emscripten-core/emscripten/commit/830fcb81c3b8a606157ece3dc72671d92947d3fa), which means it'll get hit for 3.1.25+. Any hunch on how to get those two things defined for the builds?

Hm, I supposed it was related to not having LLVM15, but you seem to be using LLVM15, so… I have no idea :(
But I have plan to come back and try to fix this when LLVM15 is stabilized

> Is there anything left to do here before merging?

AFAIK no, except merge conflicts stuff
