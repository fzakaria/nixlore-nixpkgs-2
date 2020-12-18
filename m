From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: backporting Qt < 5.14 fix
Date: Fri, 18 Dec 2020 10:24:15 +0000
Message-ID: <103802.c748007365@nixpkgs.nixlore.dev>
In-Reply-To: <103802@nixpkgs.nixlore.dev>
References: <103802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103802#issuecomment-748007365
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too don't understand exactly why apply that patch. Currently `elisa` fails to launch for me with:

```
QQmlApplicationEngine failed to load component
qrc:/qml/ElisaMainWindow.qml:175:13: Type HeaderBar unavailable
qrc:/qml/HeaderBar.qml:11:1: module "QtGraphicalEffects" is not installed
```

And applying this patch makes it work:

```
diff --git i/pkgs/applications/kde/elisa.nix w/pkgs/applications/kde/elisa.nix
index 9a51aa786fa..ee45202fe54 100644
--- i/pkgs/applications/kde/elisa.nix
+++ w/pkgs/applications/kde/elisa.nix
@@ -7,6 +7,7 @@
 , qtmultimedia
 , qtquickcontrols2
 , qtwebsockets
+, qtgraphicaleffects
 , kconfig
 , kcmutils
 , kcrash
@@ -36,6 +37,7 @@ mkDerivation rec {
     kirigami2
     qtmultimedia
     qtquickcontrols2
+    qtgraphicaleffects
     qtwebsockets
   ];
 
```

Though I don't understand why use `propagatedBuildInputs` and not normal `buildInputs`..
