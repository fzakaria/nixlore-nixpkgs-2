From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deeptools,tebreak,python3Packages.cnvkit,python3Packages.HTSeq: Fix test
Date: Sat, 31 Oct 2020 18:52:47 +0000
Message-ID: <102140.c719973241@nixpkgs.nixlore.dev>
In-Reply-To: <102140@nixpkgs.nixlore.dev>
References: <102140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102140#issuecomment-719973241
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package failed to build:
* kmymoney
```
builder for '/nix/store/3dmc2ghin4lciidqpx1835j8s0b549as-kdiagram-2.6.0.drv' failed with exit code 2; last 10 log lines:
                   from /nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev/include/QtWidgets/qabstractscrollarea.h:44,
                   from /nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev/include/QtWidgets/qabstractitemview.h:44,
                   from /nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev/include/QtWidgets/QAbstractItemView:1,
                   from /build/kdiagram-2.6.0/src/KGantt/kganttlegend.h:23,
                   from /build/kdiagram-2.6.0/src/KGantt/kganttlegend.cpp:20:
  /nix/store/gnbsmzcp9n66vssz1sfv2yw26fd9xkb5-qtbase-5.15.0-dev/include/QtGui/qfontmetrics.h:106:9: note: declared here
    106 |     int width(const QString &, int len = -1) const;
        |         ^~~~~
  make[1]: *** [CMakeFiles/Makefile2:1943: src/KGantt/CMakeFiles/KGantt.dir/all] Error 2
  make: *** [Makefile:149: all] Error 2
builder for '/nix/store/845mhhmpx3nljs0q8hqh29v0ywvng8sv-qtwebkit-5.212.0-alpha4.drv' failed with exit code 2; last 10 log lines:
  [ 67%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/UserAgentStyleSheetsData.cpp.o
  [ 67%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/PlugInsResourcesData.cpp.o
  [ 67%] Building CXX object Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/CSSGrammar.cpp.o
  /build/source/build/DerivedSources/WebCore/CSSGrammar.cpp:160:10: fatal error: CSSGrammar.hpp: No such file or directory
    160 | #include "CSSGrammar.hpp"
        |          ^~~~~~~~~~~~~~~~
  compilation terminated.
  make[2]: *** [Source/WebCore/CMakeFiles/WebCore.dir/build.make:28188: Source/WebCore/CMakeFiles/WebCore.dir/__/__/DerivedSources/WebCore/CSSGrammar.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:1629: Source/WebCore/CMakeFiles/WebCore.dir/all] Error 2
  make: *** [Makefile:182: all] Error 2
```

13 packages built:
* deeptools
* gnucash
* lasso
* matrix-synapse
* python27Packages.HTSeq
* python37Packages.HTSeq
* python37Packages.cnvkit
* python37Packages.pysaml2
* python38Packages.HTSeq
* python38Packages.cnvkit
* python38Packages.pysaml2
* tebreak
* xmlsec

The build failure seems unrelated to this pull request so LGTM on `x86_64-linux`
