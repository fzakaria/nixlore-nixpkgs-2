From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Tue, 10 Aug 2021 06:30:26 +0000
Message-ID: <133217.c895765058@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-895765058
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the changelog, it looks like the last version change mentions updating to llvm 12
https://github.com/emscripten-core/emscripten/blob/main/ChangeLog.md#2023---05262021

However building it with version 12 fails with the following
```
emscripten> /nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/system/lib/dlmalloc.c:35:1: error: static_assert failed due to requirement '(__alignof(max_align_t)) == 8' "max_align_t must be 8"
emscripten> _Static_assert(MALLOC_ALIGNMENT == 8, "max_align_t must be 8");
emscripten> ^              ~~~~~~~~~~~~~~~~~~~~~
emscripten> 1 error generated.
emscripten> emcc: error: '/nix/store/iby5mgyx2m3kgzavavlkp18x1njrxsm6-emscripten-llvm-2.0.26/bin/clang -target wasm32-unknown-emscripten -DEMSCRIPTEN -fignore-exceptions -D__EMSCRIPTEN_major__=2 -D__EMSCRIPTEN_minor__=0 -D__EMSCRIPTEN_tiny__=26 -D_LIBCPP_ABI_VERSION=2 -Dunix -D__unix -D__unix__ -Werror=implicit-function-declaration -Xclang -iwithsysroot/include/SDL --sysroot=/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/cache/sysroot -resource-dir=/nix/store/iby5mgyx2m3kgzavavlkp18x1njrxsm6-emscripten-llvm-2.0.26/lib/clang/12.0.1/ -idirafter/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/compat -Werror -fno-unroll-loops -O2 -fno-builtin -g -flto=full -DNDEBUG -c /nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/system/lib/dlmalloc.c -o /nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/cache/build/libdlmalloc/dlmalloc.o' failed (returned 1)
emscripten> Traceback (most recent call last):
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/emcc.py", line 3774, in <module>
emscripten>     sys.exit(main(sys.argv))
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/emcc.py", line 3767, in main
emscripten>     ret = run(args)
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/emcc.py", line 1102, in run
emscripten>     phase_calculate_system_libraries(state, linker_arguments, linker_inputs, newargs)
emscripten>   File "/nix/store/ad19ya4siaxhz63w0m8xh97067iahks0-python3-3.9.6/lib/python3.9/contextlib.py", line 79, in inner
emscripten>     return func(*args, **kwds)
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/emcc.py", line 2468, in phase_calculate_system_libraries
emscripten>     extra_files_to_link += system_libs.calculate([f for _, f in sorted(linker_inputs)] + extra_files_to_link, forced=state.forced_stdlibs)
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 1583, in calculate
emscripten>     add_library('libmalloc')
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 1535, in add_library
emscripten>     libs_to_link.append((lib.get_link_flag(), need_whole_archive))
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 316, in get_link_flag
emscripten>     fullpath = self.get_path()
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 308, in get_path
emscripten>     return shared.Cache.get_lib(self.get_filename(), self.build)
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/cache.py", line 137, in get_lib
emscripten>     return self.get(name, *args, **kwargs)
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/cache.py", line 165, in get
emscripten>     creator(cachename)
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 388, in build
emscripten>     create_lib(out_filename, self.build_objects(build_dir))
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 381, in build_objects
emscripten>     run_build_commands(commands)
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 89, in run_build_commands
emscripten>     shared.run_multiple_processes(commands, env=clean_env())
emscripten>   File "/nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/tools/shared.py", line 204, in run_multiple_processes
emscripten>     raise Exception('Subprocess %d/%d failed (%s)! (cmdline: %s)' % (idx + 1, len(commands), returncode_to_str(finished_process.returncode), shlex_join(commands[idx])))
emscripten> Exception: Subprocess 1/2 failed (returned 1)! (cmdline: /nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/bin/emcc -Werror -fno-unroll-loops -O2 -fno-builtin -g -flto=full -DNDEBUG -c /nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/system/lib/dlmalloc.c -o /nix/store/p4hlijd61nj0l405vjvcjwrixcycz3gs-emscripten-2.0.26/share/emscripten/cache/build/libdlmalloc/dlmalloc.o)
```
feel free to mark it as broken.
