From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.37.1 -> 1.38.0
Date: Sat, 22 May 2021 17:09:54 +0000
Message-ID: <123855.c846437256@nixpkgs.nixlore.dev>
In-Reply-To: <123855@nixpkgs.nixlore.dev>
References: <123855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123855#issuecomment-846437256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the murmur breakage to this merge request:
```
04e18727c4f1797b00e9505ac9185a38c764e0f1 is the first bad commit
commit 04e18727c4f1797b00e9505ac9185a38c764e0f1
Author: Mario Rodas <marsam@users.noreply.github.com>
Date:   Thu May 20 04:20:00 2021 +0000

    grpc: 1.37.1 -> 1.38.0
    
    https://github.com/grpc/grpc/releases/tag/v1.38.0

 pkgs/development/libraries/grpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
```
It looks like this, even though grpc inputs are conditional and default to false:
```
cd src/murmur/ && ( test -e Makefile || /nix/store/b7jqnhqn6mw9ly6dk1232hddbnc1166z-qtbase-5.15.2-dev/bin/qmake -o Makefile /build/source/src/murmur/murmur.pro PREFIX=/nix/store/zxrq27ja0pnbr47fcmlm9ywlh41v86pg-murmur-1.3.4 NIX_OUTPUT_OUT=/nix/store/zxrq27ja0pnbr47fcmlm9ywlh41v86pg-murmur-1.3.4 NIX_OUTPUT_DEV=/nix/store/zxrq27ja0pnbr47fcmlm9ywlh41v86pg-murmur-1.3.4 NIX_OUTPUT_BIN=/nix/store/zxrq27ja0pnbr47fcmlm9ywlh41v86pg-murmur-1.3.4 NIX_OUTPUT_DOC=/nix/store/zxrq27ja0pnbr47fcmlm9ywlh41v86pg-murmur-1.3.4/share/doc/qt-5.15.2 NIX_OUTPUT_QML=/nix/store/zxrq27ja0pnbr47fcmlm9ywlh41v86pg-murmur-1.3.4/lib/qt-5.15.2/qml NIX_OUTPUT_PLUGIN=/nix/store/zxrq27ja0pnbr47fcmlm9ywlh41v86pg-murmur-1.3.4/lib/qt-5.15.2/plugins CONFIG+=release CONFIG+=c++11 CONFIG+=shared CONFIG+=no-g15 CONFIG+=packaged CONFIG+=no-update CONFIG+=no-embed-qt-translations CONFIG+=bundled-celt CONFIG+=no-bundled-opus CONFIG+=no-bundled-speex DEFINES+=PLUGIN_PATH=/nix/store/zxrq27ja0pnbr47fcmlm9ywlh41v86pg-murmur-1.3.4/lib/mumble CONFIG+=no-speechd CONFIG+=no-client CONFIG+=grpc ) && make -f Makefile release
Project ERROR: pkg-config could not find package grpc
make: *** [Makefile:500: sub-src-murmur-release_ordered] Error 3
builder for '/nix/store/xr1rvv464zyh7hxv5piwrh2nzj8p024y-murmur-1.3.4.drv' failed with exit code 2
```
