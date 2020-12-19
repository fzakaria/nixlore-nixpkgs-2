From: "Flygrounder" <Flygrounder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtscreen: fix qt error
Date: Sat, 19 Dec 2020 14:04:41 +0000
Message-ID: <100868.c748479078@nixpkgs.nixlore.dev>
In-Reply-To: <100868@nixpkgs.nixlore.dev>
References: <100868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100868#issuecomment-748479078
X-GitHub-Login: Flygrounder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build my own Qt app on NixOs and I have the same error about Material plugin.
```
file:///nix/store/xjxhddd4x1ask9z5qyj39vvgjk1k7331-qtquickcontrols2-5.14.2-bin/lib/qt-5.14.2/qml/QtQuick/Controls.2/Material/qmldir: plugin cannot be loaded for module ".nix.store.xjxhddd4x1ask9z5qyj39vvgjk1k7331-qtquickcontrols2-5.14.2-bin.lib.qt-5.14.2.qml.QtQuick.Controls.Material": Module namespace 'QtQuick.Controls.Material' does not match import URI '.nix.store.xjxhddd4x1ask9z5qyj39vvgjk1k7331-qtquickcontrols2-5.14.2-bin.lib.qt-5.14.2.qml.QtQuick.Controls.Material'
```

 Seems like Nix ships it in a wrong format. The only other clue I've found on the Internet about this error is this https://stackoverflow.com/questions/55439010/how-to-configure-qml-import-path-when-using-qt5-from-nixpkgs but the only solution there is a hack with environmental variable
