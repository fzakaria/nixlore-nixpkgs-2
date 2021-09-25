From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 25 Sep 2021 19:33:33 +0000
Message-ID: <107056.c927172738@nixpkgs.nixlore.dev>
In-Reply-To: <107056@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#issuecomment-927172738
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PlPlot with WX driver (backend) doesn't build on Darwin with error message
```
[ 24%] Building CXX object src/CMakeFiles/plplot.dir/__/drivers/wxwidgets.cpp.o
/tmp/nix-build-plplot-5.15.0.drv-0/plplot-5.15.0/drivers/wxwidgets.cpp:46:18: fatal error: 'Carbon/Carbon.h' file not found
        #include <Carbon/Carbon.h>
                 ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/plplot.dir/build.make:636: src/CMakeFiles/plplot.dir/__/drivers/wxwidgets.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1930: src/CMakeFiles/plplot.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
builder for '/nix/store/shik5d6x9rpnkml3pyj8p5h4zh5kmfz8-plplot-5.15.0.drv' failed with exit code 2
error: build of '/nix/store/shik5d6x9rpnkml3pyj8p5h4zh5kmfz8-plplot-5.15.0.drv' failed
```
It would be just a missing dependency to `graphite2`, but it would be better to get fixed from the expression of `plplot` or `wxmac` than hacking here.
