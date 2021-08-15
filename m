From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Sun, 15 Aug 2021 21:00:45 +0000
Message-ID: <107747.c899109120@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-899109120
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on building [Shogun](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/machine-learning/shogun/default.nix) on Darwin, and I just encountered this same problem. Shogun is not using any framework as build input.
```
dyld: lazy symbol binding failed: Symbol not found: _dsygvx_
  Referenced from: /private/tmp/nix-build-shogun-6.1.4.drv-0/source/build/src/shogun/libshogun.18.dylib
  Expected in: /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib
```
The problem is that `libshogun.18.dylib` is linked to `libblas.dylib` instead of an absolute path to the nix store `blas` input. (Also, I think `/usr/lib/libSystem.B.dylib` should be at the end of the list?)
```
$ otool -L /private/tmp/nix-build-shogun-6.1.4.drv-0/source/build/src/shogun/libshogun.18.dylib
/private/tmp/nix-build-shogun-6.1.4.drv-0/source/build/src/shogun/libshogun.18.dylib:
        @rpath/libshogun.18.dylib (compatibility version 18.0.0, current version 18.0.0)
        libblas.dylib (compatibility version 0.0.0, current version 0.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
        /nix/store/xp5dhzzkhnvqy8ra7p9c3a4x40xn0sn9-openblas-0.3.15/lib/libopenblas.0.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/5np1akalmmqn54bzkzyd6s9mdqa0ar20-glpk-4.65/lib/libglpk.40.dylib (compatibility version 44.0.0, current version 44.0.0)
        /nix/store/00zpf7n02qndqbvqvnqfighy3q4yn5wd-protobuf-3.17.3/lib/libprotobuf.28.dylib (compatibility version 29.0.0, current version 29.3.0)
        /nix/store/l4jdxbxa5wqvyy3wmvrx4rv1izfwm8p9-json-c-0.15/lib/libjson-c.5.dylib (compatibility version 5.0.0, current version 5.1.0)
        /nix/store/4xp86qi542rlddjxndff141l4cyqw9ri-libxml2-2.9.12/lib/libxml2.2.dylib (compatibility version 12.0.0, current version 12.12.0)
        /nix/store/a4818rc7lrah3491qm52rz3rz7a1hrzf-hdf5-1.12.1/lib/libhdf5.200.dylib (compatibility version 202.0.0, current version 202.0.0)
        /nix/store/x87bqc42xmskjwf5c2a9bbzkd8aqwrca-zlib-1.2.11/lib/libz.dylib (compatibility version 1.0.0, current version 1.2.11)
        /nix/store/b2wj786d4qizfamzwhc6qfsb1yaaqsm5-curl-7.76.1/lib/libcurl.4.dylib (compatibility version 12.0.0, current version 12.0.0)
        /nix/store/5f1qxwxxp9mag9r91mdfs3w1x3y99kxm-bzip2-1.0.6.0.2/lib/libbz2.1.dylib (compatibility version 2.0.0, current version 2.6.0)
        /nix/store/mq766n41v9djm2rf74dpg4hd7n5mbwwh-xz-5.2.5/lib/liblzma.5.dylib (compatibility version 8.0.0, current version 8.5.0)
        /nix/store/3rzb7cy2qnhl99fws7qxh3brm82afy2f-snappy-1.1.8/lib/libsnappy.1.dylib (compatibility version 1.0.0, current version 1.1.8)
        /nix/store/5cv4vf1jybf00q4n82ys54pml0gvhr7d-lzo-2.10/lib/liblzo2.2.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/7cbfgb1wrdmyai3zp51f5iq6cf3afljx-nlopt-2.7.0/lib/libnlopt.0.dylib (compatibility version 0.0.0, current version 0.11.0)
        /nix/store/zzrpnbmpwgsfrsyz2lfgvha6prn5mz4r-lp_solve-5.5.2.11/lib/liblpsolve55.dylib (compatibility version 5.5.0, current version 5.5.0)
        /nix/store/65lfbr911pb98qhzi5414hx17b5j7myw-ColPack-1.0.10/lib/libColPack.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /nix/store/fsz5rxl37pamwhqkmp9w4jryfc4pfky3-libcxx-7.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
```
But the linking command is using the proper `libblas.dylib` library from `blas`:
```
/nix/store/jx31ah14p6pf488i7wwd88y2izmxi0wj-clang-wrapper-7.1.0/bin/clang++
  -Wall
  -Wno-unused-parameter
  -Wformat
  -Wformat-security
  -Wparentheses
  -Wshadow
  -Wno-unknown-pragmas
  -Wno-deprecated
  -Qunused-arguments
  -fcolor-diagnostics
  -O3
  -funroll-loops
  -dynamiclib
  -Wl,-headerpad_max_install_names
  -compatibility_version 18.0.0
  -current_version 18.0.0
  -o libshogun.18.0.dylib
  -install_name @rpath/libshogun.18.dylib
  <object_files>
  /nix/store/xvradv9zllldhlpyk93lyylm051222r9-blas-3/lib/libblas.dylib
  -lm
  -ldl
  /nix/store/fkwk7lszvf42ilk09p5z0vvb6sy0hkkq-lapack-3/lib/liblapacke.dylib
  /nix/store/5np1akalmmqn54bzkzyd6s9mdqa0ar20-glpk-4.65/lib/libglpk.dylib
  /nix/store/00zpf7n02qndqbvqvnqfighy3q4yn5wd-protobuf-3.17.3/lib/libprotobuf.dylib
  /nix/store/l4jdxbxa5wqvyy3wmvrx4rv1izfwm8p9-json-c-0.15/lib/libjson-c.dylib
  /nix/store/4xp86qi542rlddjxndff141l4cyqw9ri-libxml2-2.9.12/lib/libxml2.dylib
  /nix/store/a4818rc7lrah3491qm52rz3rz7a1hrzf-hdf5-1.12.1/lib/libhdf5.dylib
  /nix/store/x87bqc42xmskjwf5c2a9bbzkd8aqwrca-zlib-1.2.11/lib/libz.dylib
  /nix/store/4npah0kdy1jgqsbb4sw2vpbv9l2zsh18-Libsystem-1238.60.2/lib/libdl.tbd
  /nix/store/4npah0kdy1jgqsbb4sw2vpbv9l2zsh18-Libsystem-1238.60.2/lib/libm.tbd
  /nix/store/b2wj786d4qizfamzwhc6qfsb1yaaqsm5-curl-7.76.1/lib/libcurl.dylib
  /nix/store/x87bqc42xmskjwf5c2a9bbzkd8aqwrca-zlib-1.2.11/lib/libz.dylib
  /nix/store/5f1qxwxxp9mag9r91mdfs3w1x3y99kxm-bzip2-1.0.6.0.2/lib/libbz2.dylib
  /nix/store/mq766n41v9djm2rf74dpg4hd7n5mbwwh-xz-5.2.5/lib/liblzma.dylib
  /nix/store/3rzb7cy2qnhl99fws7qxh3brm82afy2f-snappy-1.1.8/lib/libsnappy.dylib
  /nix/store/5cv4vf1jybf00q4n82ys54pml0gvhr7d-lzo-2.10/lib/liblzo2.dylib
  /nix/store/7cbfgb1wrdmyai3zp51f5iq6cf3afljx-nlopt-2.7.0/lib/libnlopt.dylib
  /nix/store/zzrpnbmpwgsfrsyz2lfgvha6prn5mz4r-lp_solve-5.5.2.11/lib/liblpsolve55.dylib
  /nix/store/65lfbr911pb98qhzi5414hx17b5j7myw-ColPack-1.0.10/lib/libColPack.dylib
  /nix/store/4npah0kdy1jgqsbb4sw2vpbv9l2zsh18-Libsystem-1238.60.2/lib/libdl.tbd
  /nix/store/4npah0kdy1jgqsbb4sw2vpbv9l2zsh18-Libsystem-1238.60.2/lib/libm.tbd
  /nix/store/b2wj786d4qizfamzwhc6qfsb1yaaqsm5-curl-7.76.1/lib/libcurl.dylib
  /nix/store/5f1qxwxxp9mag9r91mdfs3w1x3y99kxm-bzip2-1.0.6.0.2/lib/libbz2.dylib
  /nix/store/mq766n41v9djm2rf74dpg4hd7n5mbwwh-xz-5.2.5/lib/liblzma.dylib
  /nix/store/3rzb7cy2qnhl99fws7qxh3brm82afy2f-snappy-1.1.8/lib/libsnappy.dylib
  /nix/store/5cv4vf1jybf00q4n82ys54pml0gvhr7d-lzo-2.10/lib/liblzo2.dylib
  /nix/store/7cbfgb1wrdmyai3zp51f5iq6cf3afljx-nlopt-2.7.0/lib/libnlopt.dylib
  /nix/store/zzrpnbmpwgsfrsyz2lfgvha6prn5mz4r-lp_solve-5.5.2.11/lib/liblpsolve55.dylib
  /nix/store/65lfbr911pb98qhzi5414hx17b5j7myw-ColPack-1.0.10/lib/libColPack.dylib
```
I've solved it by changing the name of the dependency:
``` nix
postBuild = let                                                                     
  fix_libblas = "install_name_tool -change libblas.dylib ${blas}/lib/libblas.dylib";
in lib.optional stdenv.isDarwin ''                                                  
  ${fix_libblas} src/shogun/libshogun.dylib                                         
                                                                                    
  # Fix tests                                                                       
  ${fix_libblas} bin/shogun-unit-test                                               
  # A bunch of other binaries            
'';                                                                                 
```
