From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Fri, 14 Apr 2023 02:39:21 +0000
Message-ID: <224150.c1507848648@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1507848648
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same error with cudaPackages_11_7 now, so it looks like something is going wrong with an input or some sort of library linkage.

@Ericson2314, @Artturi - xgboost with R/CUDA support started to fail a few weeks ago on the error below. I'm not familiar with icu4c and wondered if you could advise on what I might try to fix the build.
```
➜ nix-build -E "with (import $NIXPKGS{}); let xgb = xgboost.override{rLibrary = true; cudaSupport = true; cudaPackages = cudaPackages_11_7; doCheck = false;}; in rWrapper.override{ packages = [ xgb ]; }"
[1/1/4 built, 0.0 MiB DL] building r-xgboost-1.7.5 (buildPhase): [ 98%] Building CUDA object src/CMakeFiles/objxgboost.dir/tree/updater_gpu_hist.cu.o
error: builder for '/nix/store/a5nsvrhrgyc31j47iqwsykz6417zjyyb-r-xgboost-1.7.5.drv' failed with exit code 2;
       last 10 log lines:
       > [ 97%] Building CUDA object src/CMakeFiles/objxgboost.dir/tree/gpu_hist/row_partitioner.cu.o
       > [ 98%] Building CUDA object src/CMakeFiles/objxgboost.dir/tree/updater_gpu_hist.cu.o
       > [ 98%] Built target objxgboost
       > [ 99%] Building CXX object CMakeFiles/runxgboost.dir/src/cli_main.cc.o
       > [ 99%] Linking CXX executable /build/source/xgboost
       > /nix/store/8qm6sjqa09a03glzmafprpp69k74l4lm-binutils-2.40/bin/ld: /nix/store/vl893j5kphwcnqyf3qrxcmmjc8zrfa5q-icu4c-72.1/lib/libicuuc.so.72: undefined reference to `std::condition_variable::wait(std::unique_lock<std::mutex>&)@GLIBCXX_3.4.30'
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/runxgboost.dir/build.make:325: /build/source/xgboost] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:224: CMakeFiles/runxgboost.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/a5nsvrhrgyc31j47iqwsykz6417zjyyb-r-xgboost-1.7.5.drv'.
error: 1 dependencies of derivation '/nix/store/1d1f73xci70d9zj2snnbmfcc8pfz700f-R-4.2.3-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jwj4n0w8a6qjnbxl8nvq6lj4pna0s2wm-run-r.drv' failed to build
```
Sorry I'm not able to share a nixpkgs-review, but I didn't know how to override the default arguments to build the rLibrary configuration.
