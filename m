From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Fri, 20 Aug 2021 15:18:22 +0000
Message-ID: <133217.c902768507@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-902768507
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, with LLVM12 on Linux (NixOS):
```
/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/system/lib/dlmalloc.c:35:1: error: static_assert failed due to requirement '(__alignof(max_align_t)) == 8' "max_align_t must be 8"
_Static_assert(MALLOC_ALIGNMENT == 8, "max_align_t must be 8");
^              ~~~~~~~~~~~~~~~~~~~~~
1 error generated.
emcc: error: '/nix/store/c1h2187xf8lh7qdl23ngydv8n54l5z3f-emscripten-llvm-2.0.26/bin/clang -target wasm32-unknown-emscripten -DEMSCRIPTEN -fignore-exceptions -D__EMSCRIPTEN_major__=2 -D__EMSCRIPTEN_minor__=0 -D__EMSCRIPTEN_tiny__=26 -D_LIBCPP_ABI_VERSION=2 -Dunix -D__unix -D__unix__ -Werror=implicit-function-declaration -Xclang -iwithsysroot/include/SDL --sysroot=/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/cache/sysroot -resource-dir=/nix/store/c1h2187xf8lh7qdl23ngydv8n54l5z3f-emscripten-llvm-2.0.26/lib/clang/12/ -idirafter/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/compat -Werror -fno-unroll-loops -O2 -fno-builtin -g -flto=full -DNDEBUG -c /nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/system/lib/dlmalloc.c -o /nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/cache/build/libdlmalloc/dlmalloc.o' failed (returned 1)
Traceback (most recent call last):
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/emcc.py", line 3774, in <module>
    sys.exit(main(sys.argv))
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/emcc.py", line 3767, in main
    ret = run(args)
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/emcc.py", line 1102, in run
    phase_calculate_system_libraries(state, linker_arguments, linker_inputs, newargs)
  File "/nix/store/81lwy2hfqj4c1943b1x8a0qsivjhdhw9-python3-3.9.6/lib/python3.9/contextlib.py", line 79, in inner
    return func(*args, **kwds)
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/emcc.py", line 2468, in phase_calculate_system_libraries
    extra_files_to_link += system_libs.calculate([f for _, f in sorted(linker_inputs)] + extra_files_to_link, forced=state.forced_stdlibs)
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 1583, in calculate
    add_library('libmalloc')
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 1535, in add_library
    libs_to_link.append((lib.get_link_flag(), need_whole_archive))
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 316, in get_link_flag
    fullpath = self.get_path()
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 308, in get_path
    return shared.Cache.get_lib(self.get_filename(), self.build)
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/cache.py", line 137, in get_lib
    return self.get(name, *args, **kwargs)
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/cache.py", line 165, in get
    creator(cachename)
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 388, in build
    create_lib(out_filename, self.build_objects(build_dir))
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 381, in build_objects
    run_build_commands(commands)
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 89, in run_build_commands
    shared.run_multiple_processes(commands, env=clean_env())
  File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/shared.py", line 204, in run_multiple_processes
    raise Exception('Subprocess %d/%d failed (%s)! (cmdline: %s)' % (idx + 1, len(commands), returncode_to_str(finished_process.returncode), shlex_join(commands[idx])))
Exception: Subprocess 1/2 failed (returned 1)! (cmdline: /nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/bin/emcc -Werror -fno-unroll-loops -O2 -fno-builtin -g -flto=full -DNDEBUG -c /nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/system/lib/dlmalloc.c -o /nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/cache/build/libdlmalloc/dlmalloc.o)
builder for '/nix/store/ax3w8qc7rip89gfwdrcfddqf803np7gg-emscripten-2.0.26.drv' failed with exit code 1
error: build of '/nix/store/ax3w8qc7rip89gfwdrcfddqf803np7gg-emscripten-2.0.26.drv' on 'ssh://dc1-playground-builder' failed: builder for '/nix/store/ax3w8qc7rip89gfwdrcfddqf803np7gg-emscripten-2.0.26.drv' failed with exit code 1
error: builder for '/nix/store/ax3w8qc7rip89gfwdrcfddqf803np7gg-emscripten-2.0.26.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 388, in build
       >     create_lib(out_filename, self.build_objects(build_dir))
       >   File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 381, in build_objects
       >     run_build_commands(commands)
       >   File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/system_libs.py", line 89, in run_build_commands
       >     shared.run_multiple_processes(commands, env=clean_env())
       >   File "/nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/tools/shared.py", line 204, in run_multiple_processes
       >     raise Exception('Subprocess %d/%d failed (%s)! (cmdline: %s)' % (idx + 1, len(commands), returncode_to_str(finished_process.returncode), shlex_join(commands[idx])))
       > Exception: Subprocess 1/2 failed (returned 1)! (cmdline: /nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/bin/emcc -Werror -fno-unroll-loops -O2 -fno-builtin -g -flto=full -DNDEBUG -c /nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/system/lib/dlmalloc.c -o /nix/store/09mqz0l3p66abz3hkjx38xy9kyah76ms-emscripten-2.0.26/share/emscripten/cache/build/libdlmalloc/dlmalloc.o)
       > builder for '/nix/store/ax3w8qc7rip89gfwdrcfddqf803np7gg-emscripten-2.0.26.drv' failed with exit code 1
       For full logs, run 'nix log /nix/store/ax3w8qc7rip89gfwdrcfddqf803np7gg-emscripten-2.0.26.drv'.
```
