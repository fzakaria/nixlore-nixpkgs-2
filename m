From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gmic:_3.1.6_=E2=86=92_3.2.0?=
Date: Tue, 24 Jan 2023 18:32:23 +0000
Message-ID: <211600.c1402406106@nixpkgs.nixlore.dev>
In-Reply-To: <211600@nixpkgs.nixlore.dev>
References: <211600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211600#issuecomment-1402406106
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a rippling effect from https://github.com/NixOS/nixpkgs/pull/211445.

It does fix the darktable build to me.

It does, however, breaks the qmic-qt build:
```
FAILED: CMakeFiles/gmic_qt.dir/src/FilterSyncRunner.cpp.o 
/nix/store/iiq295j1z4q1sxmdbrl2j8ma3l5ns4wr-gcc-wrapper-11.3.0/bin/g++ -DGMIC_HOST=standalone -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_NO_DEBUG_OUTPUT -DQT_WIDGETS_LIB -D_IS_LINUX_ -D_IS_UNIX_ -Dcimg_appname=\"gmic\" -Dcimg_display=1 -Dcimg_use_abort -Dcimg_use_cpp11=1 -Dcimg_use_curl -Dcimg_use_fftw3 -Dcimg_use_openmp -Dcimg_use_png -Dcimg_use_vt100 -Dcimg_use_zlib -Dgmic_community -Dgmic_gui -Dgmic_is_parallel -I/build/source/build -I/build/source -I/build/source/build/gmic_qt_autogen/include -I/build/source/src -isystem /nix/store/03svkk8l8dfcbabfl9637krwdkhqvyna-qtbase-5.15.8-dev/include/QtCore -isystem /nix/store/03svkk8l8dfcbabfl9637krwdkhqvyna-qtbase-5.15.8-dev/./mkspecs/linux-g++ -isystem /nix/store/03svkk8l8dfcbabfl9637krwdkhqvyna-qtbase-5.15.8-dev/include/QtWidgets -isystem /nix/store/03svkk8l8dfcbabfl9637krwdkhqvyna-qtbase-5.15.8-dev/include/QtGui -isystem /nix/store/03svkk8l8dfcbabfl9637krwdkhqvyna-qtbase-5.15.8-dev/include/QtNetwork -DNDEBUG -Ofast -fopenmp -fPIC -std=gnu++11 -MD -MT CMakeFiles/gmic_qt.dir/src/FilterSyncRunner.cpp.o -MF CMakeFiles/gmic_qt.dir/src/FilterSyncRunner.cpp.o.d -o CMakeFiles/gmic_qt.dir/src/FilterSyncRunner.cpp.o -c /build/source/src/FilterSyncRunner.cpp
/build/source/src/FilterSyncRunner.cpp: In member function 'void GmicQt::FilterSyncRunner::swapImages(gmic_library::gmic_list<float>&)':
/build/source/src/FilterSyncRunner.cpp:77:12: error: 'struct gmic_library::gmic_list<float>' has no member named 'swap'
   77 |   _images->swap(images);
      |            ^~~~
/build/source/src/FilterSyncRunner.cpp: In member function 'void GmicQt::FilterSyncRunner::run()':
/build/source/src/FilterSyncRunner.cpp:160:69: error: invalid user-defined conversion from 'gmic_library::gmic_image<char>' to 'char' [-fpermissive]
  160 |     gmicInstance.set_variable("_persistent", PersistentMemory::image());
      |                                              ~~~~~~~~~~~~~~~~~~~~~~~^~
In file included from /build/source/src/FilterSyncRunner.cpp:35:
/nix/store/hdjr32qnmgqmysllvq6v5ds09mhvz5ja-gmic-3.2.0-dev/include/gmic.h:118:5: note: candidate is: 'gmic_library::gmic_image<T>::operator T*() [with T = char]' (near match)
  118 |     operator T*() {
      |     ^~~~~~~~
/nix/store/hdjr32qnmgqmysllvq6v5ds09mhvz5ja-gmic-3.2.0-dev/include/gmic.h:118:5: note:   no known conversion from 'char*' to 'char'
In file included from /build/source/src/FilterSyncRunner.cpp:35:
/nix/store/hdjr32qnmgqmysllvq6v5ds09mhvz5ja-gmic-3.2.0-dev/include/gmic.h:389:63: note:   initializing argument 2 of 'const char* gmic::set_variable(const char*, char, const char*, double, const unsigned int*)'
  389 |   const char *set_variable(const char *const name, const char operation='=', const char *const value=0,
      |                                                    ~~~~~~~~~~~^~~~~~~~~~~~~
/build/source/src/FilterSyncRunner.cpp:165:46: error: 'struct gmic_library::gmic_image<char>' has no member named 'move_to'
  165 |     gmicInstance.get_variable("_persistent").move_to(*_persistentMemoryOuptut);
      |                                              ^~~~~~~
/build/source/src/FilterSyncRunner.cpp:167:20: error: no matching function for call to 'gmic_library::gmic_list<float>::assign()'
  167 |     _images->assign();
      |     ~~~~~~~~~~~~~~~^~
In file included from /build/source/src/FilterSyncRunner.cpp:35:
/nix/store/hdjr32qnmgqmysllvq6v5ds09mhvz5ja-gmic-3.2.0-dev/include/gmic.h:151:19: note: candidate: 'gmic_library::gmic_list<T>& gmic_library::gmic_list<T>::assign(unsigned int) [with T = float]'
  151 |     gmic_list<T>& assign(const unsigned int n);
      |                   ^~~~~~
/nix/store/hdjr32qnmgqmysllvq6v5ds09mhvz5ja-gmic-3.2.0-dev/include/gmic.h:151:19: note:   candidate expects 1 argument, 0 provided
/build/source/src/FilterSyncRunner.cpp:168:24: error: no matching function for call to 'gmic_library::gmic_list<char>::assign()'
  168 |     _imageNames->assign();
      |     ~~~~~~~~~~~~~~~~~~~^~
In file included from /build/source/src/FilterSyncRunner.cpp:35:
/nix/store/hdjr32qnmgqmysllvq6v5ds09mhvz5ja-gmic-3.2.0-dev/include/gmic.h:151:19: note: candidate: 'gmic_library::gmic_list<T>& gmic_library::gmic_list<T>::assign(unsigned int) [with T = char]'
  151 |     gmic_list<T>& assign(const unsigned int n);
      |                   ^~~~~~
/nix/store/hdjr32qnmgqmysllvq6v5ds09mhvz5ja-gmic-3.2.0-dev/include/gmic.h:151:19: note:   candidate expects 1 argument, 0 provided
ninja: build stopped: subcommand failed.
```
The gmic-lib API seems to have changed, this change may not have been reflected to gmic-qt yet.
