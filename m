From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch-kde-qt.sh: use mirrorlist files to get sha256 sums
Date: Thu, 18 Nov 2021 15:07:18 +0000
Message-ID: <141876.c972951764@nixpkgs.nixlore.dev>
In-Reply-To: <141876@nixpkgs.nixlore.dev>
References: <141876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141876#issuecomment-972951764
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good news : )

1. getting the sha256 is much simpler: append `.sha256` to the url
2. both qt.io and kde.org provide this interface

examples:

* https://download.kde.org/stable/frameworks/5.85/attica-5.85.0.tar.xz.sha256
* https://download.qt.io/official_releases/qt/6.2/6.2.1/submodules/qtwebview-everywhere-src-6.2.1.zip.sha256

challenge:

these `*.sha256` files do not appear in the directory listing
so for example this fails
```
wget -nH -r -c --no-parent https://download.kde.org/stable/frameworks/5.85/ -A *.tar.xz.sha256
```
