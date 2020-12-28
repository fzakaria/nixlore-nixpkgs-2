From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colmapWithCuda fails to build
Date: Mon, 28 Dec 2020 09:26:44 +0000
Message-ID: <99098.c751647559@nixpkgs.nixlore.dev>
In-Reply-To: <99098@nixpkgs.nixlore.dev>
References: <99098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99098#issuecomment-751647559
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build for 20.09 as weil with the same error.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.83, NixOS, 20.09.git.647cc06986c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Taking a closer look, `cudatoolkit` really seems to be the problem, as it requires gcc <= 8:
```
[  6%] Building C object lib/SQLite/CMakeFiles/sqlite3.dir/sqlite3.c.o
In file included from /nix/store/mpz9mj03v29wmlwi2xili19lv8ldws7h-cudatoolkit-10.2.89/include/cuda_runtime.h:83,
                 from <command-line>:
/nix/store/mpz9mj03v29wmlwi2xili19lv8ldws7h-cudatoolkit-10.2.89/include/crt/host_config.h:138:2: error: #error -- unsupported GNU version! gcc versions later than 8 are not supported!
  138 | #error -- unsupported GNU version! gcc versions later than 8 are not supported!
      |  ^~~~~
In file included from /nix/store/mpz9mj03v29wmlwi2xili19lv8ldws7h-cudatoolkit-10.2.89/include/cuda_runtime.h:83,
                 from <command-line>:
/nix/store/mpz9mj03v29wmlwi2xili19lv8ldws7h-cudatoolkit-10.2.89/include/crt/host_config.h:138:2: error: #error -- unsupported GNU version! gcc versions later than 8 are not supported!
  138 | #error -- unsupported GNU version! gcc versions later than 8 are not supported!
      |  ^~~~~
[  6%] Building C object lib/Graclus/CMakeFiles/graclus.dir/metisLib/bucketsort.c.o
[  8%] Building CXX object lib/PoissonRecon/CMakeFiles/poisson_recon.dir/MarchingCubes.cpp.o
[  8%] Building CXX object lib/PoissonRecon/CMakeFiles/poisson_recon.dir/PlyFile.cpp.o
CMake Error at pba_generated_ProgramCU.cu.o.Release.cmake:220 (message):
  Error generating
  /build/source/build/lib/PBA/CMakeFiles/pba.dir//./pba_generated_ProgramCU.cu.o


make[2]: *** [lib/PBA/CMakeFiles/pba.dir/build.make:84: lib/PBA/CMakeFiles/pba.dir/pba_generated_ProgramCU.cu.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:688: lib/PBA/CMakeFiles/pba.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  8%] Building C object lib/VLFeat/CMakeFiles/vlfeat.dir/array.c.o
[  8%] Building C object lib/VLFeat/CMakeFiles/vlfeat.dir/covdet.c.o
CMake Error at sift_gpu_generated_ProgramCU.cu.o.Release.cmake:220 (message):
  Error generating
  /build/source/build/lib/SiftGPU/CMakeFiles/sift_gpu.dir//./sift_gpu_generated_ProgramCU.cu.o


make[2]: *** [lib/SiftGPU/CMakeFiles/sift_gpu.dir/build.make:84: lib/SiftGPU/CMakeFiles/sift_gpu.dir/sift_gpu_generated_ProgramCU.cu.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:742: lib/SiftGPU/CMakeFiles/sift_gpu.dir/all] Error 2
```
