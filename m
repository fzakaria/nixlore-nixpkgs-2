From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 23 Apr 2022 19:29:41 +0000
Message-ID: <169296.c1107636469@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1107636469
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 did you run `nix-build --max-jobs 1`?

@NickCao while you're at it, can you upgrade these apps to qt 6.3?

* strawberry (music player)
* qimgv (image viewer)
* qarma (dialog generator)

these should be low hanging fruit, as i've already built these with qt 6.2

> Are there any other usecases that I might have missed?

what's the status of qtwebengine?
it's not-yet needed, so can be ignored in this PR

but (afaik) it worked with qt 6.2 and it should not be too difficult to build with qt 6.3
(ignoring the fact that qtwebengine takes forever to build)

> I'm not a fan of qmake, and adding support for it would be a huge burden.

also there is [qmake2cmake.py](https://code.qt.io/cgit/qt/qtbase.git/tree/util/cmake/pro2cmake.py), which should be installed as `qtbase-dev/bin/qmake2cmake`
(has its own repo at [code.qt.io](https://code.qt.io/cgit/qt/qmake2cmake.git/) and [pypi](https://pypi.org/project/qmake2cmake/))
this "just works" in most cases, to convert qmake projects to cmake

in the rare case that someone absolutely must use `qmake` ...
by default, `qmake` will use the `qt.conf` file next to the `qmake` binary, so `qtbase-dev/bin/qt.conf`.
in simple cases, this "just works"
otherwise, "someone" would need to generate a `qt.conf` file, and set qt module paths.
qt modules like `qtdeclarative` (qml) are not included in the default `qt.conf` file.
a custom `qt.conf` can be passed by setting [QMAKESPEC](https://doc.qt.io/qt-5/qmake-environment-reference.html)
or by calling `qmake -qtconf /path/to/qt.conf` in `configurePhase`
see also https://doc.qt.io/qt-6/qt-conf.html
see also https://wiki.qt.io/CMake_Port/Porting_Guide
