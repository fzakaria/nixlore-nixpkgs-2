From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Thu, 04 May 2023 12:45:18 +0000
Message-ID: <223282.c1534715803@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1534715803
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to update emscripten to use LLVM 16 rather than a patched LLVM 15 (see #229718), the build fails with the following error (and succeeds on 15) on darwin-aarch64 at least:

```
ache:INFO: generating system library: sysroot/lib/wasm32-emscripten/lto/libcompiler_rt.a... (this will be cached in "/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot/lib/wasm32-emscripten/lto/libcompiler_rt.a" for subsequent builds)
/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_clear.c:21:33: error: unknown type name 'atomic_flag'
void atomic_flag_clear(volatile atomic_flag *object) {
                                ^
1 error generated.
emcc: error: '/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/bin/clang -target wasm32-unknown-emscripten -fignore-exceptions -fvisibility=default -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr -Werror=implicit-function-declaration --sysroot=/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot -resource-dir=/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/lib/clang/16.0.1/ -idirafter/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/fakesdl -Xclang -iwithsysroot/include/compat -O2 -Wall -Werror -fno-unroll-loops -fno-builtin -g3 -I/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/libc -c /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_clear.c -o /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/build/libcompiler_rt-tmp/atomic_flag_clear.o' failed (returned 1)
emcc: error: Subprocess 16/175 failed (returned 1)! (cmdline: /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/bin/emcc -O2 -Wall -Werror -fno-unroll-loops -fno-builtin -g -sSTRICT -I/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/libc -c /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_clear.c -o /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/build/libcompiler_rt-tmp/atomic_flag_clear.o)
/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_test_and_set.c:21:41: error: unknown type name 'atomic_flag'
_Bool atomic_flag_test_and_set(volatile atomic_flag *object) {
                                        ^
1 error generated.
/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_clear_explicit.c:21:42: error: unknown type name 'atomic_flag'
void atomic_flag_clear_explicit(volatile atomic_flag *object,
                                         ^
emcc: error: '/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/bin/clang -target wasm32-unknown-emscripten -fignore-exceptions -fvisibility=default -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr -Werror=implicit-function-declaration --sysroot=/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot -resource-dir=/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/lib/clang/16.0.1/ -idirafter/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/fakesdl -Xclang -iwithsysroot/include/compat -O2 -Wall -Werror -fno-unroll-loops -fno-builtin -g3 -I/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/libc -c /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_test_and_set.c -o /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/build/libcompiler_rt-tmp/atomic_flag_test_and_set.o' failed (returned 1)
/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_clear_explicit.c:22:33: error: unknown type name 'memory_order'
                                memory_order order) {
                                ^
2 errors generated.
emcc: error: '/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/bin/clang -target wasm32-unknown-emscripten -fignore-exceptions -fvisibility=default -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr -Werror=implicit-function-declaration --sysroot=/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot -resource-dir=/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/lib/clang/16.0.1/ -idirafter/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/fakesdl -Xclang -iwithsysroot/include/compat -O2 -Wall -Werror -fno-unroll-loops -fno-builtin -g3 -I/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/libc -c /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_clear_explicit.c -o /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/build/libcompiler_rt-tmp/atomic_flag_clear_explicit.o' failed (returned 1)
/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_signal_fence.c:21:26: error: unknown type name 'memory_order'
void atomic_signal_fence(memory_order order) {
                         ^
1 error generated.
emcc: error: '/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/bin/clang -target wasm32-unknown-emscripten -fignore-exceptions -fvisibility=default -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr -Werror=implicit-function-declaration --sysroot=/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot -resource-dir=/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/lib/clang/16.0.1/ -idirafter/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/fakesdl -Xclang -iwithsysroot/include/compat -O2 -Wall -Werror -fno-unroll-loops -fno-builtin -g3 -I/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/libc -c /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_signal_fence.c -o /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/build/libcompiler_rt-tmp/atomic_signal_fence.o' failed (returned 1)
/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_test_and_set_explicit.c:21:50: error: unknown type name 'atomic_flag'
_Bool atomic_flag_test_and_set_explicit(volatile atomic_flag *object,
                                                 ^
/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_test_and_set_explicit.c:22:41: error: unknown type name 'memory_order'
                                        memory_order order) {
                                        ^
2 errors generated.
/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_thread_fence.c:21:26: error: unknown type name 'memory_order'
void atomic_thread_fence(memory_order order) {
                         ^
emcc: error: '/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/bin/clang -target wasm32-unknown-emscripten -fignore-exceptions -fvisibility=default -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr -Werror=implicit-function-declaration --sysroot=/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot -resource-dir=/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/lib/clang/16.0.1/ -idirafter/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/fakesdl -Xclang -iwithsysroot/include/compat -O2 -Wall -Werror -fno-unroll-loops -fno-builtin -g3 -I/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/libc -c /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_flag_test_and_set_explicit.c -o /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/build/libcompiler_rt-tmp/atomic_flag_test_and_set_explicit.o' failed (returned 1)
1 error generated.
emcc: error: '/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/bin/clang -target wasm32-unknown-emscripten -fignore-exceptions -fvisibility=default -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr -Werror=implicit-function-declaration --sysroot=/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot -resource-dir=/nix/store/2qb7w9ch3qlxjkp16syga3j4bgbsclvl-emscripten-llvm-3.1.36/lib/clang/16.0.1/ -idirafter/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/fakesdl -Xclang -iwithsysroot/include/compat -O2 -Wall -Werror -fno-unroll-loops -fno-builtin -g3 -I/nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/libc -c /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/system/lib/compiler-rt/lib/builtins/atomic_thread_fence.c -o /nix/store/wbpjz395ik0ml56gp2cc8xyv9jis6bql-emscripten-3.1.36/share/emscripten/cache/build/libcompiler_rt-tmp/atomic_thread_fence.o' failed (returned 1)
```
