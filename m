From: "Congrav1ty" <Congrav1ty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeApplications uses qt514 by default while all-packages.nix uses qt515, causing incompatibilites
Date: Fri, 16 Oct 2020 20:31:12 +0000
Message-ID: <100707.c710575682@nixpkgs.nixlore.dev>
In-Reply-To: <100707@nixpkgs.nixlore.dev>
References: <100707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100707#issuecomment-710575682
X-GitHub-Login: Congrav1ty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered this when most of the stuff in `kdeconnect` wouldn't work:
```
[jdnixx@JNIXX:~]$ kdeconnect-sms
Cannot mix incompatible Qt library (5.14.2) with this library (5.15.0)
Aborted (core dumped)
```
```
[jdnixx@JNIXX:~]$ kdeconnect-app
file:///nix/store/bv6wyf4k0ahla4fr0kcrrm0yrs42yj1q-kirigami2-5.73.0/lib/qt-5.15.0/qml/org/kde/kirigami.2/private/RefreshableScrollView.qml:143:13: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
file:///nix/store/bv6wyf4k0ahla4fr0kcrrm0yrs42yj1q-kirigami2-5.73.0/lib/qt-5.15.0/qml/org/kde/kirigami.2/templates/AbstractApplicationHeader.qml:153:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
file:///nix/store/bv6wyf4k0ahla4fr0kcrrm0yrs42yj1q-kirigami2-5.73.0/lib/qt-5.15.0/qml/org/kde/kirigami.2/templates/AbstractApplicationHeader.qml:108:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
file:///nix/store/bv6wyf4k0ahla4fr0kcrrm0yrs42yj1q-kirigami2-5.73.0/lib/qt-5.15.0/qml/org/kde/kirigami.2/templates/AbstractApplicationHeader.qml:80:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
file:///nix/store/bv6wyf4k0ahla4fr0kcrrm0yrs42yj1q-kirigami2-5.73.0/lib/qt-5.15.0/qml/org/kde/kirigami.2/templates/AbstractApplicationHeader.qml:102:9: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
Cannot mix incompatible Qt library (5.14.2) with this library (5.15.0)
Aborted (core dumped)
```
