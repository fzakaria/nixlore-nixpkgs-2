From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client 3.0.3 crashes
Date: Fri, 13 Nov 2020 20:28:49 +0000
Message-ID: <103680.c727014651@nixpkgs.nixlore.dev>
In-Reply-To: <103680@nixpkgs.nixlore.dev>
References: <103680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103680#issuecomment-727014651
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to myself: https://github.com/nextcloud/desktop/commit/3427dadaeb3527e6fe395b5aa5a0e6b299afc98b breaks the Nix build for 3.1.0-rc1:

```
[ 26%] Building CXX object src/libsync/CMakeFiles/nextcloudsync.dir/creds/abstractcredentials.cpp.o
[ 27%] Building CXX object src/libsync/CMakeFiles/nextcloudsync.dir/creds/credentialscommon.cpp.o
[ 27%] Building CXX object src/libsync/CMakeFiles/nextcloudsync.dir/creds/keychainchunk.cpp.o
[ 29%] Building CXX object src/libsync/CMakeFiles/nextcloudsync.dir/creds/httpcredentials.cpp.o
[ 29%] Building CXX object src/libsync/CMakeFiles/nextcloudsync.dir/creds/dummycredentials.cpp.o
[ 30%] Building CXX object src/libsync/CMakeFiles/nextcloudsync.dir/syncfilestatustracker.cpp.o
[ 30%] Linking CXX shared library libnextcloudsync.so
/nix/store/1ar9gcmvikdk1wij0cw4fnwvl5i07ag1-binutils-2.31.1/bin/ld: cannot find -lsecret-1
collect2: error: ld returned 1 exit status
make[2]: *** [src/libsync/CMakeFiles/nextcloudsync.dir/build.make:732: src/libsync/libnextcloudsync.so.3.0.81] Error 1
make[1]: *** [CMakeFiles/Makefile2:418: src/libsync/CMakeFiles/nextcloudsync.dir/all] Error 2
make: *** [Makefile:171: all] Error 2
builder for '/nix/store/y22zm5yjc2m6dh3p34sfl8ajhisba6ss-nextcloud-client-3.1.0-rc1.drv' failed with exit code 2
error: build of '/nix/store/y22zm5yjc2m6dh3p34sfl8ajhisba6ss-nextcloud-client-3.1.0-rc1.drv' failed
```
