From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkrg: init at 0.9.5
Date: Tue, 25 Oct 2022 20:46:00 +0000
Message-ID: <159830.c1291122872@nixpkgs.nixlore.dev>
In-Reply-To: <159830@nixpkgs.nixlore.dev>
References: <159830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159830#issuecomment-1291122872
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the kernels are missing a Kconfig switch. Same error with 5.4

```
$ nix build .#linuxKernel.packages.linux_4_14.lkrg
error: builder for '/nix/store/pwkjy1ibvd7b9kv9sgxd5da8x7z5hwpb-lkrg-0.9.5-4.14.295.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from /build/source/src/modules/ksyms/p_resolve_ksym.c:19:
       > /build/source/src/modules/ksyms/../../p_lkrg_main.h:422:3: error: #error "LKRG requires CONFIG_KALLSYMS_ALL"
       >   422 |  #error "LKRG requires CONFIG_KALLSYMS_ALL"
       >       |   ^~~~~
       > make[4]: *** [/nix/store/m3qa4170lqp4c237vdd4m502vzhri7sm-linux-4.14.295-dev/lib/modules/4.14.295/source/scripts/Makefile.build:330: /build/source/src/modules/ksyms/p_resolve_ksym.o] Error 1
       > make[3]: *** [/nix/store/m3qa4170lqp4c237vdd4m502vzhri7sm-linux-4.14.295-dev/lib/modules/4.14.295/source/Makefile:1556: _module_/build/source] Error 2
       > make[2]: *** [Makefile:146: sub-make] Error 2
       > make[1]: *** [Makefile:24: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/m3qa4170lqp4c237vdd4m502vzhri7sm-linux-4.14.295-dev/lib/modules/4.14.295/build'
       > make: *** [Makefile:99: all] Error 2
       For full logs, run 'nix log /nix/store/pwkjy1ibvd7b9kv9sgxd5da8x7z5hwpb-lkrg-0.9.5-4.14.295.drv'.
```
