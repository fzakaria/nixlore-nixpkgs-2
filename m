From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] fix: add rustc-demangle
Date: Fri, 02 Sep 2022 20:01:18 +0000
Message-ID: <189504.patch.6f694b16ce3e@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/6f694b16ce3ee784c87b340921736f5e53f091a7
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 4717bc92c29f..a4194eea065a 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -28,7 +28,7 @@
 , cmake, qtbase, qt5compat, qtdeclarative, qtquick3d, qtquicktimeline
 , qtserialport, qtsvg, qttools, wrapQtAppsHook
 #, qtwebengine
-, llvmPackages, elfutils, perf, pkg-config
+, llvmPackages, elfutils, rustc-demangle, perf, pkg-config
 , withDocumentation ? false, withClangPlugins ? true
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
       qtbase qt5compat qtdeclarative qtquick3d qtquicktimeline qtserialport
-      qtsvg qttools elfutils.dev
+      qtsvg qttools elfutils.dev rustc-demangle
       #qtwebengine
     ] ++
     optionals withClangPlugins [
