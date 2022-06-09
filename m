From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pyqt: add withSerialport parameter
Date: Thu, 09 Jun 2022 13:36:45 +0000
Message-ID: <177034.patch.2c144d57862f@nixpkgs.nixlore.dev>
In-Reply-To: <177034@nixpkgs.nixlore.dev>
References: <177034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177034/commits/2c144d57862f6ae9bcde9dde8659eee926841cb3
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/5.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index c604e61a2c37..7b2b6bbc2e32 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -15,6 +15,7 @@
 , withWebKit ? false
 , withWebSockets ? false
 , withLocation ? false
+, withSerialport ? false
 }:
 
 buildPythonPackage rec {
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     ++ lib.optional withWebKit qtwebkit
     ++ lib.optional withWebSockets qtwebsockets
     ++ lib.optional withLocation qtlocation
+    ++ lib.optional withSerialport qtserialport
   ;
 
   buildInputs = with libsForQt5; [
@@ -61,6 +63,7 @@ buildPythonPackage rec {
     ++ lib.optional withWebKit qtwebkit
     ++ lib.optional withWebSockets qtwebsockets
     ++ lib.optional withLocation qtlocation
+    ++ lib.optional withSerialport qtserialport
   ;
 
   propagatedBuildInputs = [
