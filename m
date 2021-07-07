From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Wed, 07 Jul 2021 16:06:50 +0000
Message-ID: <129491.c875732002@nixpkgs.nixlore.dev>
In-Reply-To: <129491@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#issuecomment-875732002
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jspricke Thanks for jumping in here! On closer inspection, I see that the FindFLANN module does in fact use pkgconfig:

```
if(UNIX)
  find_package(PkgConfig QUIET)
  pkg_check_modules(FLANN flann)
```

And it's unchanged between the 2019 and 2020 versions. Both fail in my local `nix develop` shell in the same way— it definitely doesn't have the proper link flag for `lz4`:

```
cd /home/ciadmin/hugin-src/hugin-2019.0.0/build/src/hugin_cpfind/cpfind && /nix/store/186fa5snplvdlvimx0jgw88ls2v62zxv-cmake-3.19.7/bin/cmake -E cmake_link_script CMakeFiles/cpfind.dir/link.txt --verbose=1
/nix/store/fdy0bnh3x01rysv3cig42wq3sfcqf0zz-gcc-wrapper-10.3.0/bin/g++ -O2 -g -DNDEBUG  -fopenmp -rdynamic CMakeFiles/cpfind.dir/PanoDetector.cpp.o CMakeFiles/cpfind.dir/PanoDetectorLogic.cpp.o CMakeFiles/cpfind.dir/TestCode.cpp.o CMakeFiles/cpfind.dir/Utils.cpp.o CMakeFiles/cpfind.dir/main.cpp.o -o cpfind  -Wl,-rpath,/home/ciadmin/hugin-src/hugin-2019.0.0/build/src/hugin_cpfind/localfeatures:/home/ciadmin/hugin-src/hugin-2019.0.0/build/src/celeste:/home/ciadmin/hugin-src/hugin-2019.0.0/build/src/hugin_base: ../localfeatures/liblocalfeatures.so.0.0 -lvigraimpex -lImath -lIlmImf -lIex -lHalf -lIlmThread -lz -ljpeg -ltiff -lpng -lz -lz -lexiv2 -lpano13 ../../foreign/levmar/libhuginlevmar.a -lGLEW -lboost_filesystem -lboost_system -lfftw3 -lvigraimpex -lImath -lIlmImf -lIex -lHalf -lIlmThread -lz -ljpeg -ltiff -lpng -lz -lz -lexiv2 -llcms2 ../../celeste/libceleste.so.0.0 -lflann -lflann_cpp ../../hugin_base/libhuginbase.so.0.0 -lX11 -lGL -lGLU -lsqlite3 -lpano13 ../../foreign/levmar/libhuginlevmar.a -lGLEW -lboost_filesystem -lboost_system -lfftw3 -lvigraimpex -lImath -lIlmImf -lIex -lHalf -lIlmThread -lz -ljpeg -lpng -lz -ljpeg -lpng -ltiff -lexiv2 -llcms2 -pthread
/nix/store/scs241fp7dlrvm45d2fjbpjvygirn0ml-binutils-2.35.1/bin/ld: CMakeFiles/cpfind.dir/PanoDetectorLogic.cpp.o: undefined reference to symbol 'LZ4_compress_HC_continue'
/nix/store/scs241fp7dlrvm45d2fjbpjvygirn0ml-binutils-2.35.1/bin/ld: /nix/store/3nf85zf44vyvwr32hx53v7swljxysyjm-lz4-1.9.3/lib/liblz4.so.1: error adding symbols: DSO missing from command line
```

I shall continue to investigate.
