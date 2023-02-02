From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsForQt5.qtsystems: Fix outputs on Darwin, wrap servicefw
Date: Thu, 02 Feb 2023 13:04:51 +0000
Message-ID: <214179.patch.dd893bb29027@nixpkgs.nixlore.dev>
In-Reply-To: <214179@nixpkgs.nixlore.dev>
References: <214179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214179/commits/dd893bb290271d714498949fad202c39a407603d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Neither the tools nor QML plugins are being built on Darwin, so there's nothing to put into the bin output.

- `servicefw browse` needs Qt's sqlite db plugin, so wrap it.
---
 pkgs/development/libraries/qt-5/modules/qtsystems.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtsystems.nix b/pkgs/development/libraries/qt-5/modules/qtsystems.nix
index 31ffeda98cb1..32974bdecc67 100644
--- a/pkgs/development/libraries/qt-5/modules/qtsystems.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtsystems.nix
@@ -7,6 +7,7 @@
 , pkg-config
 , qtbase
 , udev
+, wrapQtAppsHook
 }:
 
 qtModule {
@@ -15,6 +16,7 @@ qtModule {
   outputs = [
     "out"
     "dev"
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     "bin"
   ];
 
@@ -24,6 +26,7 @@ qtModule {
 
   nativeBuildInputs = [
     pkg-config
+    wrapQtAppsHook
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -41,6 +44,10 @@ qtModule {
     "CONFIG+=upower"
   ];
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapQtApp $bin/bin/servicefw
+  '';
+
   meta = {
     maintainers = with lib.maintainers; [ OPNA2608 ];
   };
