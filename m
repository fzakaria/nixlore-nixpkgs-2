From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Sun, 05 Feb 2023 16:47:58 +0000
Message-ID: <214765.c1418141818@nixpkgs.nixlore.dev>
In-Reply-To: <214765@nixpkgs.nixlore.dev>
References: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-1418141818
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`QMAKE_LRELEASE` is determined by QMake itself.

`/nix/store/axbwbk9697fzj4akqajbh1sw653c72yl-qtbase-6.4.2-dev/mkspecs/features/lrelease.prf:10:qtPrepareTool(QMAKE_LRELEASE, lrelease)`
`/nix/store/axbwbk9697fzj4akqajbh1sw653c72yl-qtbase-6.4.2-dev/mkspecs/features/qt_functions.prf:90:defineTest(qtPrepareTool) {`

Qt5's `qtPrepareTool` is patched to deal with the binary fragmentation, is Qt6 perhaps missing that patching?
[pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0003-qtbase-mkspecs.patch](https://github.com/NixOS/nixpkgs/blob/216fbe09999764469066b1ccf05dcff45cf078e7/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0003-qtbase-mkspecs.patch#L371-L409)
