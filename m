From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QLCPlus build failed
Date: Fri, 09 Apr 2021 20:54:47 +0000
Message-ID: <118174.c816966365@nixpkgs.nixlore.dev>
In-Reply-To: <118174@nixpkgs.nixlore.dev>
References: <118174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118174#issuecomment-816966365
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but it doesn't build on my side : 
```
g++ -c -pipe -Werror -Wno-unused-local-typedefs -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_TESTLIB_LIB -DQT_CORE_LIB -DQT_TESTCASE_BUILDDIR='"/build/source/plugins/midi/test"' -I. -I../../interfaces -I../src/common -I/nix/store/yr5rh72v38dv3phshj24p3fg5fjrpdgc-qtbase-5.15.2-dev/include/QtTest -I/nix/store/yr5rh72v38dv3phshj24p3fg5fjrpdgc-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/yr5rh72v38dv3phshj24p3fg5fjrpdgc-qtbase-5.15.2-dev/mkspecs/linux-g++ -o moc_midi_test.o moc_midi_test.cpp
g++ -c -pipe -Werror -Wno-unused-local-typedefs -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG_OUTPUT -DQT_NO_DEBUG -DQT_TESTLIB_LIB -DQT_CORE_LIB -DQT_TESTCASE_BUILDDIR='"/build/source/plugins/midi/test"' -I. -I../../interfaces -I../src/common -I/nix/store/yr5rh72v38dv3phshj24p3fg5fjrpdgc-qtbase-5.15.2-dev/include/QtTest -I/nix/store/yr5rh72v38dv3phshj24p3fg5fjrpdgc-qtbase-5.15.2-dev/include/QtCore -I. -I/nix/store/yr5rh72v38dv3phshj24p3fg5fjrpdgc-qtbase-5.15.2-dev/mkspecs/linux-g++ -o moc_qlcioplugin.o moc_qlcioplugin.cpp
g++ -Wl,-O1 -Wl,-rpath,/nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib -o enttecwing_test playbackwing_test.o programwing_test.o shortcutwing_test.o wing_test.o main.o moc_playbackwing_test.o moc_programwing_test.o moc_shortcutwing_test.o moc_wing_test.o   -L/nix/store/sjf7acdq71mhv9x0ikb4gv3vll8a0y28-libGL-1.3.2/lib -L../src -lenttecwing /nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib/libQt5Widgets.so /nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib/libQt5Gui.so /nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib/libQt5Network.so /nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib/libQt5Test.so /nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib/libQt5Core.so -L/nix/store/x7yq20adbf7igg10fn418dwv7x8y0pzd-libglvnd-1.3.2/lib -lGL -lpthread   
make[3]: Leaving directory '/build/source/plugins/enttecwing/test'
make[2]: Leaving directory '/build/source/plugins/enttecwing'
g++ -Wl,-O1 -Wl,-rpath,/nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib -o midi_test midi_test.o midiprotocol.o qlcioplugin.o moc_midi_test.o moc_qlcioplugin.o   -L../src /nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib/libQt5Test.so /nix/store/7410nx3xk9a5xnw32fz0fjzzmzs6vnm4-qtbase-5.15.2/lib/libQt5Core.so -lpthread   
make[3]: Leaving directory '/build/source/plugins/midi/test'
make[2]: Leaving directory '/build/source/plugins/midi'
make[1]: Leaving directory '/build/source/plugins'
make: *** [Makefile:356: sub-plugins-make_first-ordered] Error 2
builder for '/nix/store/16k5n9k5bc0ix215d52974kb31a1nzya-qlcplus-4.12.3.drv' failed with exit code 2
cannot build derivation '/nix/store/mv720665ab5gainxvcx5w01d60xs38qv-hwdb.bin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0lp8125kg9giar10mkdh26c61kjgai7p-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0q31hv027fnnkyzc6mhgvpzs3cs4h541-udev-rules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vrqh12dk6rwhgq5hirvxsl1d0vrpjnkc-unit-systemd-udevd.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y6ylk2rypq9q9i0v0rxw94nzapvbr0r0-nixos-system-SENLPT-VIC01-21.05.git.9e377a6ce42.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y6ylk2rypq9q9i0v0rxw94nzapvbr0r0-nixos-system-SENLPT-VIC01-21.05.git.9e377a6ce42.drv' failed

```
