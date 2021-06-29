From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.svglite: Fix nativeBuildInputs
Date: Tue, 29 Jun 2021 08:58:42 +0000
Message-ID: <128602.c870412602@nixpkgs.nixlore.dev>
In-Reply-To: <128602@nixpkgs.nixlore.dev>
References: <128602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128602#issuecomment-870412602
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, I get this build error:
```
builder for '/nix/store/8m06hkbcrxazj695nh0ikdyjsm1izkrf-r-svglite-2.0.0.drv' failed with exit code 1; last 10 log lines:
  ** libs
  /nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/c++ -std=gnu++11 -I"/nix/store/yghr6b4377k3aqhzm1xm0vfjazbriikk-R-4.0.4/lib/R/include" -DNDEBUG  -I'/nix/store/cmr1g9xly0gnlgbpkvmiia2gl21yfs31-r-cpp11-0.2.7/library/cpp11/include' -I'/nix/store/28i6lkk4c2gbi3c53apvldlb0wcnd7i6-r-systemfonts-1.0.1/library/systemfonts/include'    -fpic  -g -O2  -c cpp11.cpp -o cpp11.o
  /nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/c++ -std=gnu++11 -I"/nix/store/yghr6b4377k3aqhzm1xm0vfjazbriikk-R-4.0.4/lib/R/include" -DNDEBUG  -I'/nix/store/cmr1g9xly0gnlgbpkvmiia2gl21yfs31-r-cpp11-0.2.7/library/cpp11/include' -I'/nix/store/28i6lkk4c2gbi3c53apvldlb0wcnd7i6-r-systemfonts-1.0.1/library/systemfonts/include'    -fpic  -g -O2  -c devSVG.cpp -o devSVG.o
  devSVG.cpp:21:10: fatal error: png.h: No such file or directory
     21 | #include <png.h>
        |          ^~~~~~~
  compilation terminated.
  make: *** [/nix/store/yghr6b4377k3aqhzm1xm0vfjazbriikk-R-4.0.4/lib/R/etc/Makeconf:181: devSVG.o] Error 1
  ERROR: compilation failed for package 'svglite'
  * removing '/nix/store/20jz6ihfcn5a9vcbllwraldayf1im3di-r-svglite-2.0.0/library/svglite'
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/8m06hkbcrxazj695nh0ikdyjsm1izkrf-r-svglite-2.0.0.drv' failed
```
