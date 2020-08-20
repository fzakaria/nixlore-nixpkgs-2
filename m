From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] glibc: 2.31 -> 2.32
Date: Thu, 20 Aug 2020 17:35:39 +0000
Message-ID: <95089.c677801997@nixpkgs.nixlore.dev>
In-Reply-To: <95089@nixpkgs.nixlore.dev>
References: <95089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95089#issuecomment-677801997
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new breakage is caused by a regression from `upstream/staging-next` that doesn't seem to be fixed yet:

```
qtquickcontrols> mkdir: cannot create directory '/nix/store/14kfh0l6627kvvvlg29l8nmjmzp33ipa-qtdeclarative-5.14.2-bin/lib/qt-5.14.2/qml/QtQuick/Controls': Permission denied
qtquickcontrols> make[2]: *** [Makefile:1642: install_qmlcacheinst] Error 1
qtquickcontrols> make[2]: Leaving directory '/build/qtquickcontrols-everywhere-src-5.14.2/src/controls'
qtquickcontrols> make[1]: *** [Makefile:64: sub-controls-install_subtargets] Error 2
qtquickcontrols> make[1]: Leaving directory '/build/qtquickcontrols-everywhere-src-5.14.2/src'
qtquickcontrols> make: *** [Makefile:61: sub-src-install_subtargets] Error 2
qtquickcontrols> builder for '/nix/store/0yb3ds49jb1qzmf14xypdqrkqcx7qxm8-qtquickcontrols-5.14.2.drv' failed with exit code 2
```
