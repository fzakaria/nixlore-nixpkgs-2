From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] perlPackages.CompressRawZlib: doCheck = false; for now
Date: Sat, 02 Apr 2022 12:36:05 +0000
Message-ID: <166910.c1086631134@nixpkgs.nixlore.dev>
In-Reply-To: <166910@nixpkgs.nixlore.dev>
References: <166910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166910#issuecomment-1086631134
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 166910` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- odpdown

  7 packages failed to build:

- jpsxdec
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- unoconv

  5 packages built:

- hydra-unstable
- perl532Packages.CompressRawZlib
- perl532Packages.IOCompress (perl532Packages.CompressZlib)
- perl534Packages.CompressRawZlib
- perl534Packages.IOCompress (perl534Packages.CompressZlib)

I'm getting build failures in `libreoffice`, checking if they are related:
```
[PKG] canvas_opengl_shader
[GPF] CustomTarget/oox/generated/tokenhash.inc
[PKG] UIConfig/modules/schart
[XCM] connectivity/registry/calc/org/openoffice/Office/DataAccess/Drivers-calc.xcu
[XCU] connectivity/registry/calc/org/openoffice/Office/DataAccess/Drivers.xcu
java.util.zip.ZipException: invalid entry CRC (expected 0x499bcaae but got 0xb38376cd)
        at java.base/java.util.zip.ZipInputStream.readEnd(ZipInputStream.java:409)
        at java.base/java.util.zip.ZipInputStream.read(ZipInputStream.java:198)
        at java.base/java.io.FilterInputStream.read(FilterInputStream.java:106)
        at jdk.jartool/sun.tools.jar.Main.copy(Main.java:1233)
        at jdk.jartool/sun.tools.jar.Main.update(Main.java:962)
        at jdk.jartool/sun.tools.jar.Main.run(Main.java:338)
        at jdk.jartool/sun.tools.jar.Main.main(Main.java:1665)
[LNK] StaticLibrary/libtransex.a
[UPK] 17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip
make[1]: *** [/build/libreoffice-7.2.5.2/ridljar/Jar_unoloader.mk:10: /build/libreoffice-7.2.5.2/instdir/program/classes/unoloader.jar] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:289: build] Error 2
```
