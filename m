From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtquickcontrols does not compile on master
Date: Tue, 25 Aug 2020 06:32:43 +0000
Message-ID: <96242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96242
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer compile various packages that depend on `qt5`, because `qtquickcontrols` is broken in current versions of `master`. According to git bisect, the commit that caused this issue is 5530043208f0bef7aa4963f14cf599b74e9fd7e8 by @ttuegel. The error message I during the build is:

~~~
mkdir: cannot create directory '/nix/store/w8k3lq0mxlwkjxqvak956p3jfrhhbmx7-qtdeclarative-5.14.2-bin/lib/qt-5.14.2/qml/QtQuick/Controls': Permission denied
make[2]: *** [Makefile:1642: install_qmlcacheinst] Error 1
make[2]: Leaving directory '/build/qtquickcontrols-everywhere-src-5.14.2/src/controls'
make[1]: *** [Makefile:64: sub-controls-install_subtargets] Error 2
make[1]: Leaving directory '/build/qtquickcontrols-everywhere-src-5.14.2/src'
make: *** [Makefile:61: sub-src-install_subtargets] Error 2
builder for '/nix/store/682c2y33slg99jznhp1nzcymjs8jxdnb-qtquickcontrols-5.14.2.drv' failed with exit code 2
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96242
