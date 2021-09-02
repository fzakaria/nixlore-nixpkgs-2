From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ddcci-driver: 0.3.3 -> 0.4.1
Date: Thu, 02 Sep 2021 12:38:12 +0000
Message-ID: <136179.c911632294@nixpkgs.nixlore.dev>
In-Reply-To: <136179@nixpkgs.nixlore.dev>
References: <136179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136179#issuecomment-911632294
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks compat with pre ~5
https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/commit/7f2c8e73e9e9f11466473ef971b4c583b4a3ece8

```
error: builder for '/nix/store/jl58jx619hgf7qbi2m15v0k0818w0hii-ddcci-driver-4.19.205-0.4.1.drv' failed with exit code 2;
       last 10 log lines:
       >    55 | static_assert(sizeof_field(struct ddcci_device, module) > 8);
       >       |               ^~~~~~~~~~~~
       > make[5]: *** [/nix/store/phz1jcdpywc01k4hs7jm8156vjvf5bzi-linux-4.19.205-dev/lib/modules/4.19.205-hardened1/source/scripts/Makefile.build
:310: /build/source/ddcci/ddcci.o] Error 1
       > make[4]: *** [/nix/store/phz1jcdpywc01k4hs7jm8156vjvf5bzi-linux-4.19.205-dev/lib/modules/4.19.205-hardened1/source/Makefile:1549: _module
_/build/source/ddcci] Error 2
       > make[3]: *** [Makefile:146: sub-make] Error 2
       > make[2]: *** [Makefile:24: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/phz1jcdpywc01k4hs7jm8156vjvf5bzi-linux-4.19.205-dev/lib/modules/4.19.205-hardened1/build'
       > make[1]: *** [Makefile:38: ddcci.ko] Error 2
       > make[1]: Leaving directory '/build/source/ddcci'
       > make: *** [Makefile:28: ddcci] Error 2
       For full logs, run 'nix log /nix/store/jl58jx619hgf7qbi2m15v0k0818w0hii-ddcci-driver-4.19.205-0.4.1.
```
