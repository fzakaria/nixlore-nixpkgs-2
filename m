From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calligra office build fails on unstable branch
Date: Tue, 14 Sep 2021 10:47:25 +0000
Message-ID: <137794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137794
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ 28%] Linking CXX shared library libkotext.so
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: CMakeFiles/kotext.dir/styles/KoCharacterStyle.cpp.o: in function `KoCharacterStyle::Private::calculateFontYStretch(QString const&)':
KoCharacterStyle.cpp:(.text+0x833c): undefined reference to `FcPatternBuild'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x8367): undefined reference to `FcFontMatch'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x83a1): undefined reference to `FcPatternGetString'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x83fd): undefined reference to `FcPatternDestroy'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x8405): undefined reference to `FcPatternDestroy'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x854a): undefined reference to `FcPatternDestroy'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x8552): undefined reference to `FcPatternDestroy'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x8567): undefined reference to `FcPatternDestroy'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x85a7): undefined reference to `FcPatternGetString'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x85c9): undefined reference to `FcPatternGetInteger'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x86b3): undefined reference to `FcPatternDestroy'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x86bb): undefined reference to `FcPatternDestroy'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x8764): undefined reference to `FcPatternDestroy'
/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/ld: KoCharacterStyle.cpp:(.text+0x876c): undefined reference to `FcPatternDestroy'
collect2: error: ld returned 1 exit status
make[2]: *** [libs/text/CMakeFiles/kotext.dir/build.make:1759: libs/text/libkotext.so.17.0.0] Error 1
make[1]: *** [CMakeFiles/Makefile2:10270: libs/text/CMakeFiles/kotext.dir/all] Error 2
```

Seems like some dependency versions diverged?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137794
