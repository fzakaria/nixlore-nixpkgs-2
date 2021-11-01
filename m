From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtwayland: include screenAdded behavior patch for KDE
Date: Mon, 01 Nov 2021 11:08:53 +0000
Message-ID: <144100.patch.b4f2d711bd2b@nixpkgs.nixlore.dev>
In-Reply-To: <144100@nixpkgs.nixlore.dev>
References: <144100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144100/commits/b4f2d711bd2b90a54d2b0109b37dcca22f370883
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, KDE lockscreen and menu will disappear when
re-plugging the only primary display under wayland.
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index a1d5be70c012..2ad62e06e885 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -121,6 +121,14 @@ let
     qtdeclarative = [ ./qtdeclarative.patch ];
     qtscript = [ ./qtscript.patch ];
     qtserialport = [ ./qtserialport.patch ];
+    qtwayland = [
+      # Fix KDE behavior when re-plugging the only primary display under wayland.
+      (fetchpatch {
+        name = "qtwayland-announce-an-output-after-receiving-more-complete-state.patch";
+        url = "https://invent.kde.org/qt/qt/qtwayland/-/commit/d5186701e27ad6f09f3944809cec2a25c5328026.patch";
+        sha256 = "sha256-kixkhIf8c1e9vvzK2TXvpmWjftgeEa0HmNSEvswO/Oo=";
+      })
+    ];
     qtwebengine = [
       # Fix invisible fonts with glibc 2.33: https://github.com/NixOS/nixpkgs/issues/131074
       (fetchpatch {
