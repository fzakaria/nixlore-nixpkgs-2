From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-kde-qt.sh: get sha256 from server
Date: Wed, 01 Dec 2021 11:12:07 +0000
Message-ID: <148121.c983535528@nixpkgs.nixlore.dev>
In-Reply-To: <148121@nixpkgs.nixlore.dev>
References: <148121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148121#issuecomment-983535528
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[upstream bug](https://bugreports.qt.io/browse/QTWEBSITE-1018): in rare cases, download.qt.io does not provide `.sha256` files

example: qt-6.2.2 was released today, and only there,
the `.sha256` files are [missing](https://download.qt.io/official_releases/qt/6.2/6.2.2/submodules/qtwebview-everywhere-src-6.2.2.tar.xz.sha256), also `?sha256` is [missing](https://download.qt.io/official_releases/qt/6.2/6.2.2/submodules/qtwebview-everywhere-src-6.2.2.tar.xz?sha256)
compare: [working](https://download.qt.io/official_releases/qt/6.2/6.2.1/submodules/qtwebview-everywhere-src-6.2.1.tar.xz.sha256) for qt-6.2.1
this was just a temporary issue, which disappeared a few hours later

workaround: ~~use `.mirrorlist` files ([example](https://download.qt.io/official_releases/qt/6.2/6.2.2/submodules/qtwebview-everywhere-src-6.2.2.tar.xz.mirrorlist))~~ download tar.xz file, get hash
