From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QLCPlus build failed
Date: Mon, 12 Apr 2021 21:21:04 +0000
Message-ID: <118174.c818245931@nixpkgs.nixlore.dev>
In-Reply-To: <118174@nixpkgs.nixlore.dev>
References: <118174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118174#issuecomment-818245931
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think of again a different problem : 

```
g++ -c -pipe -Werror -Wno-unused-local-typedefs -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_TESTLIB_LIB -DQT_SCRIPT_LIB -DQT_CORE_LIB -DQT_TESTCASE_BUILDDIR='"/build/source/engine/test/rgbmatrix"' -I. -I../../../plugins/interfaces -I../mastertimer -I../../src -I/nix/store/fx7i9c4f2ni2c6d8dbkygqms51mlk7bq-qtbase-5.15.2-dev/include/QtGui -I/nix/store/fx7i9c4f2ni2c6d8dbkygqms51mlk7bq-qtbase-5.15.2-dev/include/QtTest -I/nix/store/vgvwff8vha8n4alp0asp5ddhhm6scyi9-qtscript-5.15.2-dev/include/QtScript -I/nix/store/fx7i9c4f2ni2c6d8dbkygqms51mlk7bq-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/m07ifas9wwf5j7bhlj9js6zbqbk142qr-mesa-20.3.3-dev/include -I/nix/store/fx7i9c4f2ni2c6d8dbkygqms51mlk7bq-qtbase-5.15.2-dev/mkspecs/linux-g++ -o moc_mastertimer_stub.o moc_mastertimer_stub.cpp
g++ -c -pipe -Werror -Wno-unused-local-typedefs -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_TESTLIB_LIB -DQT_SCRIPT_LIB -DQT_CORE_LIB -DQT_TESTCASE_BUILDDIR='"/build/source/engine/test/rgbmatrix"' -I. -I../../../plugins/interfaces -I../mastertimer -I../../src -I/nix/store/fx7i9c4f2ni2c6d8dbkygqms51mlk7bq-qtbase-5.15.2-dev/include/QtGui -I/nix/store/fx7i9c4f2ni2c6d8dbkygqms51mlk7bq-qtbase-5.15.2-dev/include/QtTest -I/nix/store/vgvwff8vha8n4alp0asp5ddhhm6scyi9-qtscript-5.15.2-dev/include/QtScript -I/nix/store/fx7i9c4f2ni2c6d8dbkygqms51mlk7bq-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/m07ifas9wwf5j7bhlj9js6zbqbk142qr-mesa-20.3.3-dev/include -I/nix/store/fx7i9c4f2ni2c6d8dbkygqms51mlk7bq-qtbase-5.15.2-dev/mkspecs/linux-g++ -o moc_rgbmatrix_test.o moc_rgbmatrix_test.cpp
g++ -Wl,-O1 -Wl,-rpath,/nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib -o scene_test scene_test.o mastertimer_stub.o moc_scene_test.o moc_mastertimer_stub.o   -L../../src -L/nix/store/821fd1mbgf8036kmns0rdyaycgg3bc8y-libGL-1.3.2/lib -lqlcplusengine /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Test.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/q6fza5n00mfk12y3lz3lwcas4gswyaxx-libglvnd-1.3.2/lib -lGL -lpthread
make[3]: Leaving directory '/build/source/engine/test/scene'
g++ -Wl,-O1 -Wl,-rpath,/nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib -o rgbmatrix_test rgbmatrix_test.o mastertimer_stub.o moc_rgbmatrix_test.o moc_mastertimer_stub.o   -L../../src -L/nix/store/821fd1mbgf8036kmns0rdyaycgg3bc8y-libGL-1.3.2/lib -lqlcplusengine /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Test.so /nix/store/746cq9679vcdby98izs4fn67b5jpd50m-qtscript-5.15.2/lib/libQt5Script.so /nix/store/b33sv42xxspsnhfspv1n04wi0wbycq7k-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/q6fza5n00mfk12y3lz3lwcas4gswyaxx-libglvnd-1.3.2/lib -lGL -lpthread
make[3]: Leaving directory '/build/source/engine/test/rgbmatrix'
make[2]: Leaving directory '/build/source/engine/test'
make[1]: *** [Makefile:135: sub-test-make_first-ordered] Error 2
make[1]: Leaving directory '/build/source/engine'
make: *** [Makefile:98: sub-engine-make_first-ordered] Error 2
builder for '/nix/store/l9jsp2vaib9dcbacc7yxl19szqbxfv4m-qlcplus-4.12.3.drv' failed with exit code 2
error: build of '/nix/store/l9jsp2vaib9dcbacc7yxl19szqbxfv4m-qlcplus-4.12.3.drv' failed

```
