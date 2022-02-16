From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Wed, 16 Feb 2022 13:33:08 +0000
Message-ID: <142557.c1041495980@nixpkgs.nixlore.dev>
In-Reply-To: <142557@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#issuecomment-1041495980
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most packages seem to build now. `gnss-sdr` update to 0.0.15 caused a failure after 99% of it was built:
>
> ```
> include/boost/detail/iterator.hpp:13: note: '#pragma message: This header is deprecated. Use <iterator> instead.'
> [ 99%] Linking CXX static library libcore_receiver.a
> [ 99%] Built target core_receiver
> make[2]: *** No rule to make target 'volk_gnsssdr_module/install//nix/store/b7vrczjb4cj792i8jffsn1ggsh4xn3hp-gnss-sdr-0.0.15/lib/libcpu_features.a', needed by 'src/main/gnss-sdr'.  Stop.
> make[2]: *** Waiting for unfinished jobs....
> [ 99%] Building CXX object src/main/CMakeFiles/gnss-sdr.dir/main.cc.o
> [ 99%] Building CXX object src/utils/front-end-cal/CMakeFiles/front_end_cal_lib.dir/front_end_cal.cc.o
> make[1]: *** [CMakeFiles/Makefile2:2257: src/main/CMakeFiles/gnss-sdr.dir/all] Error 2
> make[1]: *** Waiting for unfinished jobs....
> [100%] Linking CXX static library libfront_end_cal_lib.a
> [100%] Built target front_end_cal_lib
> make: *** [Makefile:146: all] Error 2
> ```
>
> Perhaps this should be reported upstream..

This problem should be fix with [fix_libcpu_features_install_path.patch](https://github.com/NixOS/nixpkgs/files/8080183/fix_libcpu_features_install_path.patch.txt), at least work with gnss-sdr v0.0.16(gnuradio-3.10).

The cause of this error is the unexpect usage of CMAKE_INSTALL_LIBDIR in nix:

1. libcpu_features.a is specified via `${CMAKE_BINARY_DIR}/volk_gnsssdr_module/install/${CMAKE_INSTALL_LIBDIR}/${CMAKE_FIND_LIBRARY_PREFIXES}cpu_features${CMAKE_STATIC_LIBRARY_SUFFIX}` in top CMakeList.txt, which not work for nix.
2. volk_gnsssdr_module is configure with `-DCMAKE_INSTALL_PREFIX=${CMAKE_BINARY_DIR}/volk_gnsssdr_module/install`(via `${VOLK_GNSSSDR_CMAKE_ARGS}`), but also `-DCMAKE_INSTALL_LIBDIR=${CMAKE_INSTALL_LIBDIR}`, which cause the problem.

the attached patch simply fix below two problem, and should make the build sucess
