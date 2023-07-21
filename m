From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanout: init at unstable-2023-07-21
Date: Fri, 21 Jul 2023 15:22:39 +0000
Message-ID: <244599.c1645756024@nixpkgs.nixlore.dev>
In-Reply-To: <244599@nixpkgs.nixlore.dev>
References: <244599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244599#issuecomment-1645756024
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
make -C /nix/store/9lph03skr2gb4412shxla4ij9m6wspmc-linux-4.19.288-dev/lib/modules/4.19.288/build M=/build/source modules
  CC [M]  /build/source/fanout.o
/build/source/fanout.c:28:12: fatal error: linux/device/class.h: No such file or directory
   28 | #  include <linux/device/class.h>
      |            ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[4]: *** [/nix/store/9lph03skr2gb4412shxla4ij9m6wspmc-linux-4.19.288-dev/lib/modules/4.19.288/source/scripts/Makefile.build:310: /build/source/fanout.o] Error 1
make[3]: *** [/nix/store/9lph03skr2gb4412shxla4ij9m6wspmc-linux-4.19.288-dev/lib/modules/4.19.288/source/Makefile:1562: _module_/build/source] Error 2
make[2]: *** [Makefile:153: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make: *** [Makefile:8: all] Error 2
```
It seems to be failing with this on some of the kernels
