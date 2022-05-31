From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Tue, 31 May 2022 21:06:06 +0000
Message-ID: <175358.c1142639697@nixpkgs.nixlore.dev>
In-Reply-To: <175358@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#issuecomment-1142639697
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the checks made binaryen sucessfully compile, but left emscripten broken with a compilation error.

I tried to research it but I wasn't able to find the solution for now. If we merge this pull request, we might have to mark darwin as broken for the moment.
```
/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/system/lib/dlmalloc.c:35:1: error: static_assert failed due to requirement '(__alignof(max_align_t)) == 8' "max_align_t must be 8"
_Static_assert(MALLOC_ALIGNMENT == 8, "max_align_t must be 8");
^              ~~~~~~~~~~~~~~~~~~~~~
1 error generated.
emcc: error: '/nix/store/fkck3950645hfygd3fxjvj056yq6qwfb-emscripten-llvm-3.1.12/bin/clang -target wasm32-unknown-emscripten -DEMSCRIPTEN -D__EMSCRIPTEN_major__=3 -D__EMSCRIPTEN_minor__=1 -D__EMSCRIPTEN_tiny__=12 -fignore-exceptions -fvisibility=default -Werror=implicit-function-declaration -Xclang -iwithsysroot/include/SDL --sysroot=/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/cache/sysroot -resource-dir=/nix/store/fkck3950645hfygd3fxjvj056yq6qwfb-emscripten-llvm-3.1.12/lib/clang/11.1.0/ -idirafter/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/cache/sysroot/include -iwithsysroot/include/c++/v1 -Xclang -iwithsysroot/include/compat -O2 -Werror -fno-unroll-loops -fno-builtin -g3 -flto=full -DNDEBUG -c /nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/system/lib/dlmalloc.c -o /nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/cache/build/libdlmalloc/dlmalloc.o' failed (returned 1)
Traceback (most recent call last):
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/emcc.py", line 4039, in <module>
    sys.exit(main(sys.argv))
  File "/nix/store/gxnjdv4v6z21n2g5hp4cnnlcysaqcv83-python3-3.9.12/lib/python3.9/contextlib.py", line 79, in inner
    return func(*args, **kwds)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/emcc.py", line 4032, in main
    ret = run(args)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/emcc.py", line 1173, in run
    phase_calculate_system_libraries(state, linker_arguments, linker_inputs, newargs)
  File "/nix/store/gxnjdv4v6z21n2g5hp4cnnlcysaqcv83-python3-3.9.12/lib/python3.9/contextlib.py", line 79, in inner
    return func(*args, **kwds)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/emcc.py", line 2752, in phase_calculate_system_libraries
    extra_files_to_link += system_libs.calculate(all_linker_inputs, newargs, forced=state.forced_stdlibs)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 1906, in calculate
    libs_to_link = get_libs_to_link(args, forced, only_forced)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 1850, in get_libs_to_link
    add_library('libmalloc')
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 1798, in add_library
    libs_to_link.append((lib.get_link_flag(), need_whole_archive))
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 258, in get_link_flag
    fullpath = self.get_path()
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 250, in get_path
    return shared.Cache.get_lib(self.get_filename(), self.build)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/cache.py", line 139, in get_lib
    return self.get(name, *args, **kwargs)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/cache.py", line 167, in get
    creator(cachename)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 335, in build
    create_lib(out_filename, self.build_objects(build_dir))
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 322, in build_objects
    run_build_commands(commands)
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 77, in run_build_commands
    shared.run_multiple_processes(commands, env=clean_env())
  File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/shared.py", line 211, in run_multiple_processes
    raise Exception('Subprocess %d/%d failed (%s)! (cmdline: %s)' % (idx + 1, len(commands), returncode_to_str(finished_process.returncode), shlex_join(commands[idx])))
Exception: Subprocess 1/2 failed (returned 1)! (cmdline: /nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/bin/emcc -O2 -Werror -fno-unroll-loops -fno-builtin -g -flto=full -DNDEBUG -c /nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/system/lib/dlmalloc.c -o /nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/cache/build/libdlmalloc/dlmalloc.o)
error: builder for '/nix/store/djfkr1xy32hjj0vfh5flbz00h47v023r-emscripten-3.1.12.drv' failed with exit code 1;
       last 10 log lines:
       >     creator(cachename)
       >   File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 335, in build
       >     create_lib(out_filename, self.build_objects(build_dir))
       >   File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 322, in build_objects
       >     run_build_commands(commands)
       >   File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/system_libs.py", line 77, in run_build_commands
       >     shared.run_multiple_processes(commands, env=clean_env())
       >   File "/nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/tools/shared.py", line 211, in run_multiple_processes
       >     raise Exception('Subprocess %d/%d failed (%s)! (cmdline: %s)' % (idx + 1, len(commands), returncode_to_str(finished_process.returncode), shlex_join(commands[idx])))
       > Exception: Subprocess 1/2 failed (returned 1)! (cmdline: /nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/bin/emcc -O2 -Werror -fno-unroll-loops -fno-builtin -g -flto=full -DNDEBUG -c /nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/system/lib/dlmalloc.c -o /nix/store/afv92n878xsw9w82and84ymq7g7p8rza-emscripten-3.1.12/share/emscripten/cache/build/libdlmalloc/dlmalloc.o)
       For full logs, run 'nix log /nix/store/djfkr1xy32hjj0vfh5flbz00h47v023r-emscripten-3.1.12.drv'.
```
