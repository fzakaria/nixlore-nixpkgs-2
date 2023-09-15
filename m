From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uim: disable qt support
Date: Fri, 15 Sep 2023 07:24:39 +0000
Message-ID: <255091.c1720803840@nixpkgs.nixlore.dev>
In-Reply-To: <255091@nixpkgs.nixlore.dev>
References: <255091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255091#issuecomment-1720803840
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too have no idea what is the purpose of this package. Secondly, before https://github.com/NixOS/nixpkgs/commit/308baf304984fb5bb94f0b69f4b4dc8d5030405d , qt5 support was never enabled, and for sure it did not work since forever. However It is not that hard to fix it, and I would also say that its not accurate to say that `qt5 support is broken in uim`. Hence I propose this change:

```diff
diff --git i/pkgs/tools/inputmethods/uim/default.nix w/pkgs/tools/inputmethods/uim/default.nix
index 70d3e8e8725c..2ad8e60e8e92 100644
--- i/pkgs/tools/inputmethods/uim/default.nix
+++ w/pkgs/tools/inputmethods/uim/default.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
 
     ruby # used by sigscheme build to generate function tables
     librsvg # used by uim build to generate png pixmaps from svg
+  ] ++ lib.optionals withQt5 [
+    qt5.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -52,7 +54,7 @@ stdenv.mkDerivation rec {
   ++ lib.optional withAnthy anthy
   ++ lib.optional withGtk2 gtk2
   ++ lib.optional withGtk3 gtk3
-  ++ lib.optionals withQt5 [ qt5.qtbase.bin qt5.qtbase.dev ]
+  ++ lib.optionals withQt5 [ qt5.qtbase qt5.qtx11extras ]
   ++ lib.optional withLibnotify libnotify
   ++ lib.optional withSqlite sqlite
   ++ lib.optionals withNetworking [
```

We can apply the above while still disabling qt5 support by default, while removing the comment near it - because it is not correct, and the truth is that for no particular reason we disable qt5 support by default.
