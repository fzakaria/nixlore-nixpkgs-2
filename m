From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt5: Add debugging symbols in development builds
Date: Tue, 12 Jan 2021 23:24:06 +0000
Message-ID: <109239.patch.f26043ef9040@nixpkgs.nixlore.dev>
In-Reply-To: <109239@nixpkgs.nixlore.dev>
References: <109239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109239/commits/f26043ef90404f0c7d7d8feb439e57a8878edb42
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt5 build with developerBuild do not contain debug information as
they are stripped by the qt build process.
---
 pkgs/development/libraries/qt-5/modules/qtbase.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 5d6f91a79113..a24d75fdcd58 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -162,6 +162,8 @@ stdenv.mkDerivation {
   qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
   qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
 
+  dontStrip = developerBuild;
+
   setOutputFlags = false;
   preConfigure = ''
     export LD_LIBRARY_PATH="$PWD/lib:$PWD/plugins/platforms''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
@@ -253,6 +255,7 @@ stdenv.mkDerivation {
     ++ lib.optionals developerBuild [
       "-developer-build"
       "-no-warnings-are-errors"
+      "-force-debug-info"
     ]
     ++ (
       if (!stdenv.hostPlatform.isx86_64) then [
