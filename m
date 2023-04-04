From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: 0.6.20221022 -> 0.6.1.20230320
Date: Tue, 04 Apr 2023 03:15:51 +0000
Message-ID: <224575.patch.01ceca76ac21@nixpkgs.nixlore.dev>
In-Reply-To: <224575@nixpkgs.nixlore.dev>
References: <224575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224575/commits/01ceca76ac21b5df4196f2d0d029b932b16846ff
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/documentation/zeal/default.nix | 29 ++++++++++++------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
index 3a8b7122c7ff..27988d5ee565 100644
--- a/pkgs/data/documentation/zeal/default.nix
+++ b/pkgs/data/documentation/zeal/default.nix
@@ -17,15 +17,17 @@
 
 let
   isQt5 = lib.versions.major qtbase.version == "5";
-in stdenv.mkDerivation rec {
+
+in
+stdenv.mkDerivation rec {
   pname = "zeal";
-  version = "0.6.20221022";
+  version = "0.6.1.20230320";
 
   src = fetchFromGitHub {
     owner = "zealdocs";
     repo = "zeal";
-    rev = "7ea03e4bb9754020e902a2989f56f4bc42b85c82";
-    sha256 = "sha256-BozRLlws56i9P7Qtc5qPZWgJR5yhYqnLQsEdsymt5us=";
+    rev = "a617ae5e06b95cec99bae058650e55b98613916d";
+    hash = "sha256-WL2uqA0sZ5Q3lZIA9vkLVyfec/jBkfGcWb6XQ7AuM94=";
   };
 
   # we only need this if we are using a version that hasn't been released. We
@@ -39,16 +41,15 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake extra-cmake-modules pkg-config wrapQtAppsHook ];
 
-  buildInputs =
-    [
-      qtbase
-      qtimageformats
-      qtwebengine
-      libarchive
-      libXdmcp
-      libpthreadstubs
-      xcbutilkeysyms
-    ] ++ lib.optionals isQt5 [ qtx11extras ];
+  buildInputs = [
+    qtbase
+    qtimageformats
+    qtwebengine
+    libarchive
+    libXdmcp
+    libpthreadstubs
+    xcbutilkeysyms
+  ] ++ lib.optionals isQt5 [ qtx11extras ];
 
   meta = with lib; {
     description = "A simple offline API documentation browser";
