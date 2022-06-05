From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6: remove all references to aliases
Date: Sun, 05 Jun 2022 08:55:24 +0000
Message-ID: <176347.patch.f3d83a189961@nixpkgs.nixlore.dev>
In-Reply-To: <176347@nixpkgs.nixlore.dev>
References: <176347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176347/commits/f3d83a18996193e9bb13cb9ec5caf89484bd54ab
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3688fe70f4ddece54a8a468fa90209066675f0e0)
---
 pkgs/development/libraries/qt-6/modules/qtbase.nix      | 4 ++--
 pkgs/development/libraries/qt-6/modules/qtwebengine.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index f5ca3497a242..bf210633fc4f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -37,7 +37,7 @@
 , libdrm
 , libdatrie
 , lttng-ust
-, epoxy
+, libepoxy
 , libiconv
 , dbus
 , fontconfig
@@ -152,7 +152,7 @@ stdenv.mkDerivation rec {
     xorg.libXdmcp
     xorg.libXtst
     xorg.xcbutilcursor
-    epoxy
+    libepoxy
   ] ++ (with unixODBCDrivers; [
     psql
     sqlite
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index 88254ab15890..400fe6aba125 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -63,7 +63,7 @@
 , libxslt
 , lcms2
 , re2
-, kerberos
+, libkrb5
 , enableProprietaryCodecs ? true
 }:
 
@@ -215,7 +215,7 @@ qtModule rec {
     # Pipewire
     pipewire
 
-    kerberos
+    libkrb5
   ];
 
   buildInputs = [
