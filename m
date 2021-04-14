From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qutebrowser: 2.1.1 -> 2.2.0
Date: Wed, 14 Apr 2021 13:57:36 +0000
Message-ID: <119376.c819539232@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376#issuecomment-819539232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to handle this upstream if there's a way qutebrowser can find the correct path.

I wouldn't know of any unless PyQtWebEngine exposes the path.
The only hacky way I could come up with is reading the `RUNPATH` of `lib/python3.8/site-packages/PyQt5/QtWebEngine.so` which will, on NixOS, list the paths to search `libQt5WebEngine.so` in. In addition, `$LD_LIBRARY_PATH` would have to be searched of course.

Output of `readelf -d /nix/store/g23xzn6p982ixc2a8qrw8k2zlr33c522-python3.8-PyQtWebEngine-5.15.4/lib/python3.8/site-packages/PyQt5/QtWebEngine.so`:
```
Dynamic section at offset 0xd9d0 contains 43 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libQt5WebEngine.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5WebEngineCore.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5Quick.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5Gui.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5QmlModels.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5WebChannel.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5Qml.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5Network.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5Positioning.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libQt5Core.so.5]
 0x0000000000000001 (NEEDED)             Shared library: [libGL.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/afk7n4smc775fw21nv1dgrk5a199csdq-qtbase-5.15.2/lib:/nix/store/v3xi47p44wfdgc06hw9i90nqdja7d2xn-libGL-1.3.2/lib:/nix/store/4mccd2j6x2681nyzb64bdqv0wplabj79-qtdeclarative-5.15.2/lib:/nix/store/cm9xlykpb2856rjfx481106nfajlg79d-qtlocation-5.15.2/lib:/nix/store/hlpwjy7fx4kdhb099wd7z17la2pf3fpp-qtwebchannel-5.15.2/lib:/nix/store/i54rflnrgibbqjmn09si163i0svvdd98-qtwebengine-5.15.3-a059e74/lib:/nix/store/1jn6apz0fa9h9x7rl3v6vwiymwnjznwv-glibc-2.32-40/lib:/nix/store/hsw0sq8y0a46fxc2d7krgyr6p5dy71kd-gcc-10.2.0-lib/lib]
 0x000000000000000c (INIT)               0x5000
 0x000000000000000d (FINI)               0x9a8c
 0x0000000000000019 (INIT_ARRAY)         0xe5a8
 0x000000000000001b (INIT_ARRAYSZ)       16 (bytes)
 0x000000000000001a (FINI_ARRAY)         0xe5b8
 0x000000000000001c (FINI_ARRAYSZ)       8 (bytes)
 0x0000000000000004 (HASH)               0x200
 0x000000006ffffef5 (GNU_HASH)           0x680
 0x0000000000000005 (STRTAB)             0x1098
 0x0000000000000006 (SYMTAB)             0x6a8
 0x000000000000000a (STRSZ)              5471 (bytes)
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000003 (PLTGOT)             0xecc0
 0x0000000000000002 (PLTRELSZ)           2184 (bytes)
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000017 (JMPREL)             0x45f0
 0x0000000000000007 (RELA)               0x2790
 0x0000000000000008 (RELASZ)             7776 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000000000001e (FLAGS)              BIND_NOW
 0x000000006ffffffb (FLAGS_1)            Flags: NOW
 0x000000006ffffffe (VERNEED)            0x26d0
 0x000000006fffffff (VERNEEDNUM)         4
 0x000000006ffffff0 (VERSYM)             0x25f8
 0x000000006ffffff9 (RELACOUNT)          310
 0x0000000000000000 (NULL)               0x0
```
