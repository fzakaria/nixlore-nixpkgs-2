From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaverwps: enable parallel build
Date: Thu, 27 Jan 2022 10:33:36 +0000
Message-ID: <156976.c1023067811@nixpkgs.nixlore.dev>
In-Reply-To: <156976@nixpkgs.nixlore.dev>
References: <156976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156976#issuecomment-1023067811
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my 16-core machine the build fails consistently in parallel mode:

```
$ nix build -f. reaverwps
...
       last 10 log lines:
       > gcc -DCONF_DIR='"/var/db/reaver-wps-1.4/reaver"' -DREAVER_DATABASE='"/var/db/reaver-wps-1.4/reaver/reaver.db"' -Wall -g -O2 sigalrm.c -c
       > gcc -DCONF_DIR='"/var/db/reaver-wps-1.4/reaver"' -DREAVER_DATABASE='"/var/db/reaver-wps-1.4/reaver/reaver.db"' -Wall -g -O2 -Ilibwps sigint.c -c
       > gcc -DCONF_DIR='"/var/db/reaver-wps-1.4/reaver"' -DREAVER_DATABASE='"/var/db/reaver-wps-1.4/reaver/reaver.db"' -Wall -g -O2 iface.c -c
       > In file included from iface.h:40,
       >                  from iface.c:34:
       > lwe/iwlib.h:61:10: fatal error: wireless.h: No such file or directory
       >    61 | #include "wireless.h"
       >       |          ^~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:67: iface.o] Error 1
```

Full build log: [reaver-wps-1.4-parallel.log.txt](https://github.com/NixOS/nixpkgs/files/7949655/reaver-wps-1.4-parallel.log.txt)

I think it will either require fixing header/binary dependencies upstream or explicitly disabling parallelism.
