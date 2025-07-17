From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Thu, 17 Jul 2025 13:39:48 +0000
Message-ID: <214765.c3084119783@nixpkgs.nixlore.dev>
In-Reply-To: <214765@nixpkgs.nixlore.dev>
References: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-3084119783
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, if you look at the source of `qtPrepareTool`, there is [`$$eval(QT_TOOL.$${2}.binary)`](https://github.com/qt/qtbase/blob/d43337e7f39d55d84a59d1b54fc28a10da8ff1a7/mkspecs/features/qt_functions.prf#L100) which should make patching files unnecessary and you should be able to simply add `QT_TOOL.lrelease.binary=${lib.getDev qttools}/bin/lrelease` to `qmakeFlags`.
