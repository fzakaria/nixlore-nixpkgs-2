From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 5.15 is not building
Date: Mon, 08 Nov 2021 01:13:37 +0000
Message-ID: <144894.c962729239@nixpkgs.nixlore.dev>
In-Reply-To: <144894@nixpkgs.nixlore.dev>
References: <144894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144894#issuecomment-962729239
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `rtw_br_ext.c` in the upstream kernel source. It looks like you are building a third-party kernel module, probably `linuxPackages_latest.rtl8188eus-aircrack`, as would have been clear from the full context of the error if you had included it:
```
/build/source/core/rtw_br_ext.c:20:11: fatal error: net/ipx.h: No such file or directory
   20 |  #include <net/ipx.h>
      |           ^~~~~~~~~~~
compilation terminated.
make[2]: *** [/nix/store/hagl7b1dyi3y7m16vxdhcxargc4ddqyl-linux-5.15-dev/lib/modules/5.15.0/source/scripts/Makefile.build:277: /build/source/core/rtw_br_ext.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [/nix/store/hagl7b1dyi3y7m16vxdhcxargc4ddqyl-linux-5.15-dev/lib/modules/5.15.0/source/Makefile:1868: /build/source] Error 2
make[1]: Leaving directory '/nix/store/hagl7b1dyi3y7m16vxdhcxargc4ddqyl-linux-5.15-dev/lib/modules/5.15.0/build'
make: *** [Makefile:2062: modules] Error 2
builder for '/nix/store/3cffq01hyd5c1h2kwklc322sgi81y7mi-rtl8188eus-aircrack-5.15-unstable-2021-05-04.drv' failed with exit code 2
error: build of '/nix/store/3cffq01hyd5c1h2kwklc322sgi81y7mi-rtl8188eus-aircrack-5.15-unstable-2021-05-04.drv' failed
```
This module was marked broken in #144858. It will need a patch for kernel 5.15 compatibility.
