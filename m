From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p julia doesnt work on osx
Date: Tue, 11 Oct 2022 13:08:38 +0000
Message-ID: <192218.c1274662269@nixpkgs.nixlore.dev>
In-Reply-To: <192218@nixpkgs.nixlore.dev>
References: <192218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192218#issuecomment-1274662269
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That gets it further along in the process, but eventually the build reaches a point where it needs to call `julia` and when it does it can't locate `libgcc_s.dylib`:

```
JULIA usr/lib/julia/corecompiler.ji
ERROR: Unable to load dependent library libgcc_s.1.1.dylib
Message:dlopen(libgcc_s.1.1.dylib, 0x000A): tried: '/private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/usr/lib/libgcc_s.1.1.dylib' (no such file), '/nix/store/xdc73dwdxz1v1llz0kc7vdhlfzbykiii-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libgcc_s.1.1.dylib' (no such file), '/private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/usr/bin/../lib/libgcc_s.1.1.dylib' (no such file), '/nix/store/xdc73dwdxz1v1llz0kc7vdhlfzbykiii-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/libgcc_s.1.1.dylib' (no such file), 'libgcc_s.1.1.dylib' (no such file), '/usr/local/lib/libgcc_s.1.1.dylib' (no such file), '/usr/lib/libgcc_s.1.1.dylib' (no such file), '/private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/base/libgcc_s.1.1.dylib' (no such file)
make[1]: *** [sysimage.mk:61: /private/tmp/nix-build-julia-1.8.2.drv-0/julia-1.8.2/usr/lib/julia/corecompiler.ji] Error 1
make: *** [Makefile:82: julia-sysimg-ji] Error 2
```

This library does exist on my machine:

```
$ find /nix/store -iname '*libgcc_s*'
/nix/store/bhlcyrh0zx99d84a0pvyil82cnp4mzfh-libSystem-11.0.0/lib/libgcc_s.1.tbd
/nix/store/i34pl7nbci48xxchr5shk2a62s9jj1x2-gfortran-11.2.0-lib/lib/libgcc_s.1.1.dylib
/nix/store/23k6r5z47xi4czn32qcvvrbimd1nx8dh-gcc-11.2.0-lib/lib/libgcc_s.1.1.dylib
```

Just not where it's trying to look:

```
$ ls /nix/store/xdc73dwdxz1v1llz0kc7vdhlfzbykiii-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/
CoreFoundation.framework
$ find /nix/store/xdc73dwdxz1v1llz0kc7vdhlfzbykiii-apple-framework-CoreFoundation-11.0.0/Library/Frameworks/ -iname '*libgcc_s*'
```

I've tried a couple of different things to try to fix that (mostly adding things to the `JULIA_RPATH` variable), but my knowledge of build processes in general is fairly limited and on a Mac it's completely non-existent.
