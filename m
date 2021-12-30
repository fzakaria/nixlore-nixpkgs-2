From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: 27.0.1 -> 27.2.0
Date: Thu, 30 Dec 2021 20:47:14 +0000
Message-ID: <152697.c1003176537@nixpkgs.nixlore.dev>
In-Reply-To: <152697@nixpkgs.nixlore.dev>
References: <152697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152697#issuecomment-1003176537
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/nix/store/ddk2dzzailyx2cs7w7db617w3v5ggpyx-obs-nvfbc-0.0.4.drv'...
building '/nix/store/7ja58yjrf96873q96zjgnw9hgd5cyrxc-obs-websocket-4.9.1.drv'...
building '/nix/store/691a8if39wpd6r6iwl7bs09kpjw804h0-InstallNDISDK_v4_Linux.tar.gz.drv'...
builder for '/nix/store/691a8if39wpd6r6iwl7bs09kpjw804h0-InstallNDISDK_v4_Linux.tar.gz.drv' failed with exit code 1; last 10 log lines:

    https://ndi.tv/sdk/

  Once you have downloaded the file, please use the following command and
  re-run the installation:

    $ nix-prefetch-url file://$PWD/InstallNDISDK_v4_Linux.tar.gz

  ***
cannot build derivation '/nix/store/cw216jgmk11f13v83w3w4v54q35xr8ww-ndi-4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bxqjzfms7kfmdkxhbz5ryfndwaqy4baw-obs-ndi-4.9.1.drv': 1 dependencies couldn't be built
builder for '/nix/store/ddk2dzzailyx2cs7w7db617w3v5ggpyx-obs-nvfbc-0.0.4.drv' failed with exit code 1; last 10 log lines:
  FAILED: nvfbc.so.p/nvfbc.c.o
  gcc -Invfbc.so.p -I. -I.. -I/nix/store/1fbrwmybda87v9cljcl65pnrwcjbm8c3-libglvnd-1.3.4-dev/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c99 -fPIC -pthread -MD -MQ nvfbc.so.p/nvfbc.c.o -MF nvfbc.so.p/nvfbc.c.o.d -o nvfbc.so.p/nvfbc.c.o -c ../nvfbc.c
  In file included from ../nvfbc.c:32:
  /nix/store/aflfv02rhr4hs0ni6b5lqaqjhs9pfbn7-obs-studio-27.2.0-beta1/include/obs/util/threading.h: In function 'pthread_mutex_init_recursive':
  /nix/store/aflfv02rhr4hs0ni6b5lqaqjhs9pfbn7-obs-studio-27.2.0-beta1/include/obs/util/threading.h:61:42: error: 'PTHREAD_MUTEX_RECURSIVE' undeclared (first use in this function); did you mean 'PTHREAD_MUTEX_RECURSIVE_NP'?
     61 |   ret = pthread_mutexattr_settype(&attr, PTHREAD_MUTEX_RECURSIVE);
        |                                          ^~~~~~~~~~~~~~~~~~~~~~~
        |                                          PTHREAD_MUTEX_RECURSIVE_NP
  /nix/store/aflfv02rhr4hs0ni6b5lqaqjhs9pfbn7-obs-studio-27.2.0-beta1/include/obs/util/threading.h:61:42: note: each undeclared identifier is reported only once for each function it appears in
  ninja: build stopped: subcommand failed.
builder for '/nix/store/7ja58yjrf96873q96zjgnw9hgd5cyrxc-obs-websocket-4.9.1.drv' failed with exit code 2; last 10 log lines:
                   from /nix/store/ihwd7nsmdwhrpz9h6qsxlaaqpj9dp545-qtbase-5.15.3-dev/include/QtCore/qfuture.h:45,
                   from /nix/store/ihwd7nsmdwhrpz9h6qsxlaaqpj9dp545-qtbase-5.15.3-dev/include/QtCore/QtCore:97,
                   from /nix/store/ihwd7nsmdwhrpz9h6qsxlaaqpj9dp545-qtbase-5.15.3-dev/include/QtConcurrent/QtConcurrentDepends:3,
                   from /nix/store/ihwd7nsmdwhrpz9h6qsxlaaqpj9dp545-qtbase-5.15.3-dev/include/QtConcurrent/QtConcurrent:3,
                   from /build/source/src/WSServer.cpp:26:
  /nix/store/ihwd7nsmdwhrpz9h6qsxlaaqpj9dp545-qtbase-5.15.3-dev/include/QtCore/qmutex.h:140:14: note: declared here
    140 |     explicit QMutex(RecursionMode mode);
        |              ^~~~~~
  make[1]: *** [CMakeFiles/Makefile2:84: CMakeFiles/obs-websocket.dir/all] Error 2
  make: *** [Makefile:136: all] Error 2
```
