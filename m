From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_jacktrip_1.5.3_=E2=86=92_1.10.1?=
Date: Sun, 20 Aug 2023 11:02:21 +0000
Message-ID: <247933.c1685255300@nixpkgs.nixlore.dev>
In-Reply-To: <247933@nixpkgs.nixlore.dev>
References: <247933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247933#issuecomment-1685255300
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating to 1.10.1, but compilation fails with this error:
```
...
qmake5 found: YES (/nix/store/dg22lkxp1jfcyw1i971zlydi87w837ad-qtbase-5.15.9-dev/bin/qmake) 5.15.9
Could not find: Core Qt5Core in /nix/store/dg22lkxp1jfcyw1i971zlydi87w837ad-qtbase-5.15.9-dev/lib
Run-time dependency qt5 (modules: Core, Gui, Network, NetworkAuth, Qml, Quick, QuickControls2, Svg, WebSockets, Widgets) found: NO (tried pkgconfig and config-tool)

meson.build:178:12: ERROR: Dependency "qt5" not found, tried pkgconfig and config-tool
```

Even though Qt5Core is defined here: `/nix/store/dg22lkxp1jfcyw1i971zlydi87w837ad-qtbase-5.15.9-dev/lib/pkgconfig/Qt5Core.pc`.

I'm not really familiar with those build tools, so not sure how to further debug this.

The change is here: https://github.com/iwanb/nixpkgs/commit/00520caf1d8a41eb95fdc4ec40493675d384fd7f
