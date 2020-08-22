From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nheko fails to build on master / latest channells
Date: Sat, 22 Aug 2020 14:22:52 +0000
Message-ID: <94942.c678647096@nixpkgs.nixlore.dev>
In-Reply-To: <94942@nixpkgs.nixlore.dev>
References: <94942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94942#issuecomment-678647096
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopen please, as nheko still fails to build:
```
-> % NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz nix-shell -p nix-info --run "nix-info -m"                         
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - channels(sivizius): `""`
 - nixpkgs: `/nix/store/jsykdbjami60yj1sv6zx30w6p8ga4ah9-master.tar.gz`
-> % NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz nix-shell --pure -p nheko
…
[ 38%] Building CXX object CMakeFiles/nheko.dir/cmake_pch_x86_64.hxx.gch
[ 39%] Building CXX object CMakeFiles/nheko.dir/src/dialogs/FallbackAuth.cpp.o
[ 39%] Building CXX object CMakeFiles/nheko.dir/src/dialogs/CreateRoom.cpp.o
[ 39%] Building CXX object CMakeFiles/nheko.dir/src/dialogs/ImageOverlay.cpp.o
[ 39%] Building CXX object CMakeFiles/nheko.dir/src/dialogs/InviteUsers.cpp.o
[ 39%] Building CXX object CMakeFiles/nheko.dir/src/dialogs/JoinRoom.cpp.o
[ 40%] Building CXX object CMakeFiles/nheko.dir/src/dialogs/LeaveRoom.cpp.o
[ 40%] Building CXX object CMakeFiles/nheko.dir/src/dialogs/Logout.cpp.o
[ 40%] Building CXX object CMakeFiles/nheko.dir/src/dialogs/MemberList.cpp.o
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [CMakeFiles/nheko.dir/build.make:621: CMakeFiles/nheko.dir/src/dialogs/CreateRoom.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [CMakeFiles/nheko.dir/build.make:636: CMakeFiles/nheko.dir/src/dialogs/FallbackAuth.cpp.o] Error 1
make[2]: *** [CMakeFiles/nheko.dir/build.make:681: CMakeFiles/nheko.dir/src/dialogs/JoinRoom.cpp.o] Error 1
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [CMakeFiles/nheko.dir/build.make:726: CMakeFiles/nheko.dir/src/dialogs/MemberList.cpp.o] Error 1
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [CMakeFiles/nheko.dir/build.make:651: CMakeFiles/nheko.dir/src/dialogs/ImageOverlay.cpp.o] Error 1
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [CMakeFiles/nheko.dir/build.make:711: CMakeFiles/nheko.dir/src/dialogs/Logout.cpp.o] Error 1
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [CMakeFiles/nheko.dir/build.make:666: CMakeFiles/nheko.dir/src/dialogs/InviteUsers.cpp.o] Error 1
g++: error: unrecognized command line option '-Xarch_x86_64'; did you mean '-march=x86-64'?
make[2]: *** [CMakeFiles/nheko.dir/build.make:696: CMakeFiles/nheko.dir/src/dialogs/LeaveRoom.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:173: CMakeFiles/nheko.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
builder for '/nix/store/7jxfl7dl6522ll98k3415q4dq5hz3fjv-nheko-0.7.2.drv' failed with exit code 2
error: build of '/nix/store/7jxfl7dl6522ll98k3415q4dq5hz3fjv-nheko-0.7.2.drv' failed
```
