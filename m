From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xdgmenumaker: 1.5 -> 1.6
Date: Fri, 10 Jun 2022 11:39:39 +0000
Message-ID: <177169.patch.fff47df0474a@nixpkgs.nixlore.dev>
In-Reply-To: <177169@nixpkgs.nixlore.dev>
References: <177169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177169/commits/fff47df0474ac3f22db749aa83abf99a81e86414
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2a4b80a24d79cdfb0ad12986f5f0b7c18bd650b7)
---
 pkgs/applications/misc/xdgmenumaker/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/xdgmenumaker/default.nix b/pkgs/applications/misc/xdgmenumaker/default.nix
index 2028ca1c78e8..357fa7f59648 100644
--- a/pkgs/applications/misc/xdgmenumaker/default.nix
+++ b/pkgs/applications/misc/xdgmenumaker/default.nix
@@ -1,7 +1,9 @@
 { lib
 , fetchFromGitHub
-, glib
+, atk
+, gdk-pixbuf
 , gobject-introspection
+, pango
 , python3Packages
 , txt2tags
 , wrapGAppsHook
@@ -10,13 +12,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "xdgmenumaker";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "gapan";
     repo = pname;
     rev = version;
-    sha256 = "1vrsp5c1ah7p4dpwd6aqvinpwzd8crdimvyyr3lbm3c6cwpyjmif";
+    sha256 = "Q38m8YrvkkTCY2dByvPj+Ee1DMSUbWvwSDI0kW182bU=";
   };
 
   format = "other";
@@ -32,7 +34,9 @@ python3Packages.buildPythonApplication rec {
   ];
 
   buildInputs = [
-    glib
+    atk
+    gdk-pixbuf
+    pango
   ];
 
   pythonPath = with python3Packages; [
@@ -44,10 +48,6 @@ python3Packages.buildPythonApplication rec {
     "PREFIX=${placeholder "out"}"
   ];
 
-  installFlags = [
-    "DESTDIR="
-  ];
-
   preFixup = ''
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
