From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Sun, 19 Jun 2022 14:55:04 +0000
Message-ID: <178171.c1159748121@nixpkgs.nixlore.dev>
In-Reply-To: <178171@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#issuecomment-1159748121
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtwebengine build error: `internal compiler error: Segmentation fault`

thrown from random locations ...
```
[25974/29280] CXX obj/third_party/blink/renderer/core/core/core_jumbo_207.o
FAILED: obj/third_party/blink/renderer/core/core/core_jumbo_207.o 

/nix/store/j5vhrywqmz1ixwhsmmjjxa85fpwryzh0-gcc-11.3.0/include/c++/11.3.0/tuple:1069:36: internal compiler error: Segmentation fault
 1069 |         : _Inherited(__a1, __a2) { }
      |                                    ^
```
or
```
[25885/29280] CXX obj/third_party/blink/renderer/core/core/core_jumbo_262.o
FAILED: obj/third_party/blink/renderer/core/core/core_jumbo_262.o 

../../../../../src/3rdparty/chromium/third_party/blink/renderer/core/timing/performance.h:318:8: internal compiler error: Segmentation fault
  318 |   void Trace(Visitor*) const override;
      |        ^~~~~
```
[qtwebengine-6.3.1.error.log.gz](https://github.com/NixOS/nixpkgs/files/8935754/qtwebengine-6.3.1.error.log.gz)

similar to [QTBUG-103573: GCC internal compiler error: Segmentation fault when trying to compile Qt 6.3](https://bugreports.qt.io/browse/QTBUG-103573)

simlar to [gentoo bug 663770: dev-qt/qtwebengine-5.11.1 fails to build with insufficient memory](https://bugs.gentoo.org/663770)

caused by setting NINJAFLAGS, even with high values like `NINJAFLAGS="-j128 -l128"`

&rarr; reverting "fix ninja flags"
