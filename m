From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] colmap: fix for cuda11.6/gcc11
Date: Thu, 21 Apr 2022 20:52:09 +0000
Message-ID: <169623.c1105747555@nixpkgs.nixlore.dev>
In-Reply-To: <169623@nixpkgs.nixlore.dev>
References: <169623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169623#issuecomment-1105747555
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing some build failures:
```
error: builder for '/nix/store/cz0ng75yp2xvcdm9pfjpq3z5clr6panz-colmap-3.7.drv' failed with exit code 2;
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
       For full logs, run 'nix log /nix/store/cz0ng75yp2xvcdm9pfjpq3z5clr6panz-colmap-3.7.drv'.
error: builder for '/nix/store/w6gr8cjy42n5y544nxpfx9vcasm2k6aw-colmap-3.7.drv' failed with exit code 2;
       last 10 log lines:
       > (.text+0x5d80): undefined reference to `std::__throw_bad_array_new_length()'
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: (.text+0x5d8a): undefined reference to `std::__throw_bad_array_new_length()'
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/22wgdfnkh18gva3aw2ymfzyb44z1pfrc-boost-1.77.0/lib/libboost_program_options-mt-x64.a(cmdline.o): in function `boost::program_options::detail::cmdline::run()':
       > (.text+0x6c76): undefined reference to `std::__throw_bad_array_new_length()'
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/22wgdfnkh18gva3aw2ymfzyb44z1pfrc-boost-1.77.0/lib/libboost_program_options-mt-x64.a(cmdline.o):(.text+0x6c84): more undefined references to `std::__throw_bad_array_new_length()' follow
       > /nix/store/m2vh2ny7bqpwij1gpmvl5gxj7y4dgr4f-binutils-2.38/bin/ld: /nix/store/33fy01bvz2s4fq7nb536mbvcy1ifdknz-glog-0.6.0/lib/libglog.so: undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [src/exe/CMakeFiles/colmap_exe.dir/build.make:256: src/exe/colmap] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:803: src/exe/CMakeFiles/colmap_exe.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/w6gr8cjy42n5y544nxpfx9vcasm2k6aw-colmap-3.7.drv'.
error: 2 dependencies of derivation '/nix/store/5fiaywf2vncf60gyd4vlpazglmlxiqvb-review-shell.drv' failed to build
```
