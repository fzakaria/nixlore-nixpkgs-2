From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Sat, 23 Oct 2021 21:25:00 +0000
Message-ID: <142557.c950217925@nixpkgs.nixlore.dev>
In-Reply-To: <142557@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#issuecomment-950217925
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most packages seem to build now. `gnss-sdr` update to 0.0.15 caused a failure after 99% of it was built:
```
include/boost/detail/iterator.hpp:13: note: '#pragma message: This header is deprecated. Use <iterator> instead.'
[ 99%] Linking CXX static library libcore_receiver.a
[ 99%] Built target core_receiver
make[2]: *** No rule to make target 'volk_gnsssdr_module/install//nix/store/b7vrczjb4cj792i8jffsn1ggsh4xn3hp-gnss-sdr-0.0.15/lib/libcpu_features.a', needed by 'src/main/gnss-sdr'.  Stop.
make[2]: *** Waiting for unfinished jobs....
[ 99%] Building CXX object src/main/CMakeFiles/gnss-sdr.dir/main.cc.o
[ 99%] Building CXX object src/utils/front-end-cal/CMakeFiles/front_end_cal_lib.dir/front_end_cal.cc.o
make[1]: *** [CMakeFiles/Makefile2:2257: src/main/CMakeFiles/gnss-sdr.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[100%] Linking CXX static library libfront_end_cal_lib.a
[100%] Built target front_end_cal_lib
make: *** [Makefile:146: all] Error 2
```
Perhaps this should be reported upstream..
