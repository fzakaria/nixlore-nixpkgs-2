From: "Dirk Osburg" <github.com@dirk-osburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arandr: 0.1.10 -> 0.1.11
Date: Fri, 14 Jul 2023 12:34:58 +0000
Message-ID: <243463.patch.99a22c81fb93@nixpkgs.nixlore.dev>
In-Reply-To: <243463@nixpkgs.nixlore.dev>
References: <243463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243463/commits/99a22c81fb93a22ebbcf4697f34d5250079f2394
X-GitHub-Login: borg1622
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added myself (itc-ger) to list of maintainers
---
 pkgs/tools/X11/arandr/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
index 6c4c89e88887..2f1e63fd0c28 100644
--- a/pkgs/tools/X11/arandr/default.nix
+++ b/pkgs/tools/X11/arandr/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchurl
+, fetchFromGitLab
 , python3Packages
 , gobject-introspection
 , gsettings-desktop-schemas
@@ -13,11 +14,13 @@ let
 in
 buildPythonApplication rec {
   pname = "arandr";
-  version = "0.1.10";
+  version = "0.1.11";
 
-  src = fetchurl {
-    url = "https://christian.amsuess.com/tools/arandr/files/${pname}-${version}.tar.gz";
-    sha256 = "135q0llvm077jil2fr92ssw3p095m4r8jfj0lc5rr3m71n4srj6v";
+  src = fetchFromGitLab {
+    owner = "${pname}";
+    repo = "${pname}";
+    rev = "${version}";
+    sha256 = "sha256-nQtfOKAnWKsy2DmvtRGJa4+Y9uGgX41BeHpd9m4d9YA=";
   };
 
   preBuild = ''
@@ -31,10 +34,10 @@ buildPythonApplication rec {
   nativeBuildInputs = [ gobject-introspection wrapGAppsHook ];
   propagatedBuildInputs = [ xrandr pygobject3 ];
 
-  meta = {
+  meta = with lib; {
     homepage = "https://christian.amsuess.com/tools/arandr/";
     description = "A simple visual front end for XRandR";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.domenkozar ];
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ domenkozar itcger ];
   };
 }
