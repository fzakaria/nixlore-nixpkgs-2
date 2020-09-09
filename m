From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile: fix build
Date: Wed, 09 Sep 2020 15:45:03 +0000
Message-ID: <97437.c689648373@nixpkgs.nixlore.dev>
In-Reply-To: <97437@nixpkgs.nixlore.dev>
References: <97437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97437#issuecomment-689648373
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I'm seeing the failure
```
/nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: cannot find -lsecret-1
collect2: error: ld returned 1 exit status
make[2]: *** [src/desktop/CMakeFiles/drawpile.dir/build.make:1585: bin/drawpile-2.1.17] Error 1
make[1]: *** [CMakeFiles/Makefile2:513: src/desktop/CMakeFiles/drawpile.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
error: --- Error --------------------------------------------------------------------------------------------------------------------------------------------------- nix-build
error: --- Error --- nix-daemon
builder for '/nix/store/lhp8rsv75n0kkhkw0wlsmz1cns1qbqq4-drawpile-2.1.17.drv' failed with exit code 2; last 10 log lines:
  [ 99%] Building CXX object src/desktop/CMakeFiles/drawpile.dir/bundled/QtColorWidgets/color_names.cpp.o
  [ 99%] Building CXX object src/desktop/CMakeFiles/drawpile.dir/qrc_color_widgets.cpp.o
  [ 99%] Building CXX object src/desktop/CMakeFiles/drawpile.dir/qrc_cursors.cpp.o
  [100%] Building CXX object src/desktop/CMakeFiles/drawpile.dir/qrc_builtin.cpp.o
  [100%] Linking CXX executable ../../bin/drawpile
  /nix/store/iygzjy14i075hkxr2gq8cpfjvk2rkx0b-binutils-2.31.1/bin/ld: cannot find -lsecret-1
  collect2: error: ld returned 1 exit status
  make[2]: *** [src/desktop/CMakeFiles/drawpile.dir/build.make:1585: bin/drawpile-2.1.17] Error 1
  make[1]: *** [CMakeFiles/Makefile2:513: src/desktop/CMakeFiles/drawpile.dir/all] Error 2
```

tbh this should fail a lot earlier with CMake. Perhaps a bug could be filed?
