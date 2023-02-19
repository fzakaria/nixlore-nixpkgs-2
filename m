From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gmic:_3.2.0_=E2=86=92_3.2.1?=
Date: Sun, 19 Feb 2023 05:53:50 +0000
Message-ID: <217086.c1435890065@nixpkgs.nixlore.dev>
In-Reply-To: <217086@nixpkgs.nixlore.dev>
References: <217086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217086#issuecomment-1435890065
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted `gmic-qt` with

```nix
{
  version = "3.2.1";

  src = fetchFromGitHub {
    owner = "c-koi";
    repo = "gmic-qt";
    rev = "v.${version}";
    sha256 = "sha256-z+GtYLBcHVufXwdeSd8WKmPmU1+/EKMv26kNaEgyt5w=";
  };
}
```

But got a build failure. I don't do C++.

```
[30/96] Building CXX object CMakeFiles/gmic_qt.dir/src/FilterSelector/FiltersModelReader.cpp.o
FAILED: CMakeFiles/gmic_qt.dir/src/FilterSelector/FiltersModelReader.cpp.o 
/nix/store/l0fvy72hpfdpjjs3dk4112f57x7r3dlm-gcc-wrapper-12.2.0/bin/g++ -DGMIC_HOST=standalone -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_NO_DEBUG_OUTPUT -DQT_WIDGETS_LIB -D_IS_LINUX_ -D_IS_UNIX_ -Dcimg_appname=\"gmic\" -Dcimg_display=1 -Dcimg_use_abort -Dcimg_use_cpp11=1 -Dcimg_use_curl -Dcimg_use_fftw3 -Dcimg_use_openmp -Dcimg_use_png -Dcimg_use_vt100 -Dcimg_use_zlib -Dgmic_community -Dgmic_core -Dgmic_gui -Dgmic_is_parallel -I/build/source/build -I/build/source -I/build/source/build/gmic_qt_autogen/include -I/build/source/src -isystem /nix/store/f12pqvwk7zd90yikqsx1rp0kjsxa2fk2-qtbase-5.15.8-dev/include/QtCore -isystem /nix/store/f12pqvwk7zd90yikqsx1rp0kjsxa2fk2-qtbase-5.15.8-dev/./mkspecs/linux-g++ -isystem /nix/store/f12pqvwk7zd90yikqsx1rp0kjsxa2fk2-qtbase-5.15.8-dev/include/QtWidgets -isystem /nix/store/f12pqvwk7zd90yikqsx1rp0kjsxa2fk2-qtbase-5.15.8-dev/include/QtGui -isystem /nix/store/f12pqvwk7zd90yikqsx1rp0kjsxa2fk2-qtbase-5.15.8-dev/include/QtNetwork -DNDEBUG -Ofast -fopenmp -fPIC -std=gnu++11 -MD -MT CMakeFiles/gmic_qt.dir/src/FilterSelector/FiltersModelReader.cpp.o -MF CMakeFiles/gmic_qt.dir/src/FilterSelector/FiltersModelReader.cpp.o.d -o CMakeFiles/gmic_qt.dir/src/FilterSelector/FiltersModelReader.cpp.o -c /build/source/src/FilterSelector/FiltersModelReader.cpp
In file included from /build/source/src/FilterSelector/FiltersModelReader.cpp:41:
/nix/store/gvs63afis09j2g0h63nlralbfbcingyg-gmic-3.2.1-dev/include/gmic.h:191:21: fatal error: gmic.cpp: No such file or directory
  191 | #define cimg_plugin "gmic.cpp"
      |                     ^~~~~~~~~~
compilation terminated.
```
