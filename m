From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Sat, 04 Jun 2022 08:41:50 +0000
Message-ID: <175510.c1146569528@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1146569528
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> combine the `qtbase` `dev` and `out` attributes into a single derivation to please qmake

yepp, qt doesn't like nix's multi-prefix filesystem

instead of fixing qmake, you could try porting [pyqtbuild](https://www.riverbankcomputing.com/hg/PyQt-builder/file/tip/pyqtbuild/builder.py) to cmake with [pro2cmake](https://code.qt.io/cgit/qt/qtbase.git/tree/util/cmake/pro2cmake.py) (aka qmake2cmake) (should be in qtbase or qtbase.dev)
pyqtbuild uses `qmake -query` to build `self.qt_configuration`
then generates a `.pro` file and calls `self._run_qmake`
