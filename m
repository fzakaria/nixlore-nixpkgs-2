From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] colmap: fix for cuda11.6/gcc11
Date: Fri, 22 Apr 2022 00:29:45 +0000
Message-ID: <169623.c1105882756@nixpkgs.nixlore.dev>
In-Reply-To: <169623@nixpkgs.nixlore.dev>
References: <169623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169623#issuecomment-1105882756
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new failure log:
```
error: builder for '/nix/store/jjv1jdvs0w8c9j5hz5l071apmlnhym3k-colmap-3.7.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: (.text+0x5d8a): undefined reference to `std::__throw_bad_array_new_length()'
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/22wgdfnkh18gva3aw2ymfzyb44z1pfrc-boost-1.77.0/lib/libboost_program_options-mt-x64.a(cmdline.o): in function `boost::program_options::detail::cmdline::run()':
       > (.text+0x6c76): undefined reference to `std::__throw_bad_array_new_length()'
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: (.text+0x6c84): undefined reference to `std::__throw_bad_array_new_length()'
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/22wgdfnkh18gva3aw2ymfzyb44z1pfrc-boost-1.77.0/lib/libboost_program_options-mt-x64.a(cmdline.o):(.text+0x7ab2): more undefined references to `std::__throw_bad_array_new_length()' follow
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/33fy01bvz2s4fq7nb536mbvcy1ifdknz-glog-0.6.0/lib/libglog.so: undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [src/exe/CMakeFiles/colmap_exe.dir/build.make:251: src/exe/colmap] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:775: src/exe/CMakeFiles/colmap_exe.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/jjv1jdvs0w8c9j5hz5l071apmlnhym3k-colmap-3.7.drv'.
[1/0/2 built (1 failed), 0.0 MiB DL] building colmap-3.7 (buildPhase): (1215): herethread 'tokio-runtime-worker' panicked at 'borked calling describe_instance_status: HttpDispatch(HttpDispatchError { message: "Error during dispatch: connection closed before message completed" })', src/main.rs:55:8
                                                                                                  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: builder for '/nix/store/1pdrpxz7f1n0gxrcnnw4sqvynmqrhggl-colmap-3.7.drv' failed with exit code 2;
       last 10 log lines:
       >   537 |       static constexpr intmax_t den = type::den;
       >       |                                  ^~~
       > CMake Error at colmap_cuda_generated_patch_match_cuda.cu.o.Release.cmake:280 (message):
       >   Error generating file
       >   /build/source/build/src/CMakeFiles/colmap_cuda.dir/mvs/./colmap_cuda_generated_patch_match_cuda.cu.o
       >
       >
       > make[2]: *** [src/CMakeFiles/colmap_cuda.dir/build.make:91: src/CMakeFiles/colmap_cuda.dir/mvs/colmap_cuda_generated_patch_match_cuda.cu.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:768: src/CMakeFiles/colmap_cuda.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/1pdrpxz7f1n0gxrcnnw4sqvynmqrhggl-colmap-3.7.drv'.
error: 2 dependencies of derivation '/nix/store/xl46g31f9ykhvsbiv6y3zr60xpim28gk-review-shell.drv' failed to build
```
