From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Sun, 05 Feb 2023 19:29:02 +0000
Message-ID: <214765.c1418245192@nixpkgs.nixlore.dev>
In-Reply-To: <214765@nixpkgs.nixlore.dev>
References: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-1418245192
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a Lumina-specific workaround because they build their localisation manually:

https://github.com/lumina-desktop/lumina/blob/3dbfc711785df2e9cb43a2a8e593638abaceb64d/src-qt5/OS-detect.pri#L113
https://github.com/lumina-desktop/lumina/blob/3dbfc711785df2e9cb43a2a8e593638abaceb64d/src-qt5/core/lumina-open/lumina-open.pro#L89-L90

Setting `LRELEASE` as a QMake flag does nothing for projects that do it via `CONFIG += lrelease`. And `qtPrepareTool` doesn't care about what's already stored in the target variable so setting `QMAKE_LRELEASE` doesn't work either.
