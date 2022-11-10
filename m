From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkrg: init at 0.9.5
Date: Thu, 10 Nov 2022 05:23:22 +0000
Message-ID: <159830.c1309793702@nixpkgs.nixlore.dev>
In-Reply-To: <159830@nixpkgs.nixlore.dev>
References: <159830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159830#issuecomment-1309793702
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And there is another problem with latest kernel `6.0.7` only on aarch64 (amd64 compiling fine, but with warnings):
Logs: https://logs.nix.ci/?key=nixos/nixpkgs.159830&attempt_id=c92b4bfb-b8bc-4493-9031-ff59e75a357d
```
       >   CC [M]  /build/source/src/modules/exploit_detection/p_exploit_detection.o
       > /build/source/src/modules/exploit_detection/p_exploit_detection.c: In function 'p_ed_enforce_pcfi':
       > /build/source/src/modules/exploit_detection/p_exploit_detection.c:1651:22: error: storage size of 'p_frame' isn't known
       >  1651 |    struct stackframe p_frame;
       >       |                      ^~~~~~~
       > /build/source/src/modules/exploit_detection/p_exploit_detection.c:1651:22: warning: unused variable 'p_frame' [-Wunused-variable]
       > make[2]: *** [/nix/store/7rzvz643i32l5syilv6l45gv7jdvf26l-linux-6.0.7-dev/lib/modules/6.0.7-gnu/source/scripts/Makefile.build:249: /build/source/src/modules/exploit_detection/p_exploit_detection.o] Error 1
       > make[1]: *** [/nix/store/7rzvz643i32l5syilv6l45gv7jdvf26l-linux-6.0.7-dev/lib/modules/6.0.7-gnu/source/Makefile:1852: /build/source] Error 2
       > make[1]: Leaving directory '/nix/store/7rzvz643i32l5syilv6l45gv7jdvf26l-linux-6.0.7-dev/lib/modules/6.0.7-gnu/build'
       > make: *** [Makefile:99: all] Error 2
       For full logs, run 'nix log /nix/store/631gvmmdyj0w4xigkspxflpmp00nz18w-lkrg-0.9.5-6.0.7.drv'.
```
cc: @solardiz Should we mark 6.0.x kernels as broken only for aarch64?

EDIT: we added this patch https://github.com/lkrg-org/lkrg/commit/a4e5c00f13f7081b346bc3736e4c035e3d17d3f7 now it build :)
