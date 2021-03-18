From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5.qtwebengine: 5.15.2 -> 5.15.3
Date: Thu, 18 Mar 2021 19:20:10 +0000
Message-ID: <116724.c802222202@nixpkgs.nixlore.dev>
In-Reply-To: <116724@nixpkgs.nixlore.dev>
References: <116724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116724#issuecomment-802222202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

912ea22 does not build:
```
/build/qtwebengine-a059e74/src/core/api/qtwebenginecoreglobal_p.h:54:10: fatal error: QtWebEngineCore/qtwebenginecoreglobal.h: No such file or directory
   54 | #include <QtWebEngineCore/qtwebenginecoreglobal.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[24358/25112] CXX obj/third_party/blink/renderer/platform/loader/loader/loader_jumbo_4.o
In file included from gen/third_party/blink/renderer/platform/loader/loader_jumbo_4.cc:10:
./../../3rdparty/chromium/third_party/blink/renderer/platform/loader/fetch/resource_load_scheduler.cc: In member function 'void blink::ResourceLoadScheduler::ShowConsoleMessageIfNeeded()':
./../../3rdparty/chromium/third_party/blink/renderer/platform/loader/fetch/resource_load_scheduler.cc:437:18: warning: variable 'target_option' set but not used [-Wunused-but-set-variable]
  437 |   ThrottleOption target_option;
      |                  ^~~~~~~~~~~~~
[24360/25112] CXX obj/third_party/blink/renderer/platform/platform/platform_jumbo_60.o
ninja: build stopped: subcommand failed.
make[3]: *** [Makefile.gn_run:370: run_ninja] Error 1
make[3]: Leaving directory '/build/qtwebengine-a059e74/src/core'
make[2]: *** [Makefile:82: sub-gn_run-pro-make_first] Error 2
make[2]: Leaving directory '/build/qtwebengine-a059e74/src/core'
make[1]: *** [Makefile:80: sub-core-make_first] Error 2
make[1]: Leaving directory '/build/qtwebengine-a059e74/src'
make: *** [Makefile:49: sub-src-make_first] Error 2
builder for '/nix/store/9hs1v19x014zmqml63fr88qsm4q11kl5-qtwebengine-5.15.3-a059e740.drv' failed with exit code 2
```
