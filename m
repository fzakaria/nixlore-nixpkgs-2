From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtbase-5.15.2 fails to build
Date: Mon, 21 Jun 2021 15:39:48 +0000
Message-ID: <127688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127688
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
qtbase version 5.15.2 fails to build with the following message:
```
g++ -c -include .pch/Qt5Core -pipe -O3 -std=c++1z -fvisibility=hidden -fvisibility-inlines-hidden -Wall -Wextra -Wvla -Wdate-time -Wshift-overflow=2 -Wduplicated-cond -Wno-stringop-overflow -Wno-format-overflow -D_REENTRANT -fPIC -DQT_NO_LINKED_LIST -DQT_NO_JAVA_STYLE_ITERATORS -DQT_NO_USING_NAMESPACE -DQT_NO_FOREACH -DQFLOAT16_INCLUDE_FAST -DELF_INTERPRETER=\"/nix/store/7ak01ip6fq80ck05x8gj6q8l04wdh8i5-glibc-2.32-46/lib/ld-linux-x86-64.so.2\" -DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_BUILD_CORE_LIB -DQT_BUILDING_QT -DQT_NO_CAST_TO_ASCII -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_DEPRECATED_WARNINGS_SINCE=0x060000 -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -I. -Iglobal -I../3rdparty/md5 -I../3rdparty/md4 -I../3rdparty/sha3 -I../3rdparty -I../3rdparty/double-conversion/include -I../3rdparty/harfbuzz/src -I../3rdparty/forkfd -I../3rdparty/tinycbor/src -I.rcc -I../../include -I../../include/QtCore -I../../include/QtCore/5.15.2 -I../../include/QtCore/5.15.2/QtCore -I.moc -I.tracegen -I/nix/store/7n4w2wm2scf8g87prwhj4j2sghrfadw9-glib-2.68.2-dev/include/glib-2.0 -I/nix/store/j5w3vbr77fv3rlmjlfxdgmjm5i5la4zp-glib-2.68.2/lib/glib-2.0/include -I/nix/store/yh80irlwhdzjybg1q8wv9j36jghv9m2s-icu4c-69.1-dev/include -I/nix/store/7vpidlknvzvhviskd9slhdg5jzrbwps6-zlib-1.2.11-dev/include -I/nix/store/w33j6jz6013abxyny8yrxfkc5zza5m16-libjpeg-turbo-2.1.0-dev/include -I/nix/store/46lkvzv19czn7rz8g377sx8dfp40ig1c-harfbuzz-2.8.0-dev/include -I/nix/store/30pcrnshhsc8ziacb7wk6m2qrp81szds-openssl-1.1.1k-dev/include -I/nix/store/6i00vzsp92sxk6akbqazz7z3pvx2vsdx-libX11-1.7.1/include -I/nix/store/a9rwchv1b0rl7kvy8njckvx6gx15p7m2-libXext-1.3.4/include -I/nix/store/kjzdpi049wy84hmplgxfc537adrvifyd-libXrender-0.9.10/include -I/nix/store/xyjlpswcvasmxjg254mcd6vwndlqv15b-cups-2.3.3-dev/include -I/nix/store/msa1mxdv3s197kqzxdss3al6y0hk24ff-mariadb-connector-c-3.1.12/include -I../../mkspecs/linux-g++ -o .obj/qfloat16.o global/qfloat16.cpp
In file included from global/qfloat16.cpp:305:
global/qfloat16_f16c.c:57:6: error: redefinition of 'void qFloatToFloat16_fast(quint16*, const float*, qsizetype)'
   57 | void qFloatToFloat16_fast(quint16 *out, const float *in, qsizetype len) Q_DECL_NOEXCEPT
      |      ^~~~~~~~~~~~~~~~~~~~
global/qfloat16.cpp:253:13: note: 'void qFloatToFloat16_fast(quint16*, const float*, qsizetype)' previously defined here
  253 | static void qFloatToFloat16_fast(quint16 *, const float *, qsizetype) noexcept
      |             ^~~~~~~~~~~~~~~~~~~~
In file included from global/qfloat16.cpp:305:
global/qfloat16_f16c.c:73:6: error: redefinition of 'void qFloatFromFloat16_fast(float*, const quint16*, qsizetype)'
   73 | void qFloatFromFloat16_fast(float *out, const quint16 *in, qsizetype len) Q_DECL_NOEXCEPT
      |      ^~~~~~~~~~~~~~~~~~~~~~
global/qfloat16.cpp:258:13: note: 'void qFloatFromFloat16_fast(float*, const quint16*, qsizetype)' previously defined here
  258 | static void qFloatFromFloat16_fast(float *, const quint16 *, qsizetype) noexcept
      |             ^~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [Makefile:22876: .obj/qfloat16.o] Error 1
make[2]: Leaving directory '/build/qtbase-everywhere-src-5.15.2/src/corelib'
make[1]: *** [Makefile:171: sub-corelib-make_first] Error 2
make[1]: Leaving directory '/build/qtbase-everywhere-src-5.15.2/src'
make: *** [Makefile:51: sub-src-make_first] Error 2
```

**To Reproduce**
Steps to reproduce the behavior:
1. checkout nixpkgs revision 96b4d11ad58e6b314f7a6928e0fb23920eeaf6fa
2. build `libsForQt5.qt5.qtbase`
3. wait until error message

**Expected behavior**
build shouldn't fail

**Notify maintainers**
@qknight @ttuegel @periklis @bkchr

**Metadata**
 - `x86_64-linux`
 - system: `0`
 - host os: `Linux 5.10.43, NixOS, 21.11.20210614.73e98d5 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210604_8e6ee1b`

Maintainer information:
```yaml
attribute:
 - libsForQt5.qt5.qtbase
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127688
