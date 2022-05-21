From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jflap: add XDG desktop item
Date: Sat, 21 May 2022 16:34:04 +0000
Message-ID: <173905.patch.2b0c735a7f90@nixpkgs.nixlore.dev>
In-Reply-To: <173905@nixpkgs.nixlore.dev>
References: <173905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173905/commits/2b0c735a7f90b091399926de9dbc3fab5bc3a72c
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/programming/jflap/default.nix     | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/applications/science/programming/jflap/default.nix b/pkgs/applications/science/programming/jflap/default.nix
index 908d526eece0..25851844583a 100644
--- a/pkgs/applications/science/programming/jflap/default.nix
+++ b/pkgs/applications/science/programming/jflap/default.nix
@@ -3,6 +3,8 @@
 , fetchurl
 , jre8
 , makeWrapper
+, makeDesktopItem
+, copyDesktopItems
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -16,6 +18,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [
     makeWrapper
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -24,6 +27,28 @@ stdenvNoCC.mkDerivation rec {
 
   dontUnpack = true;
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "jflap";
+      desktopName = "jflap";
+      genericName = "Formal language application";
+      exec = "jflap";
+      icon = fetchurl {
+        url = "https://www.jflap.org/jflapLogo2.jpg";
+        sha256 = "sha256-IiworHI+GT6Fm6B0E+FXnKe+hN8nZYPrxHGZFAcsWDw=";
+      };
+      comment = meta.description;
+      categories = [
+        "Development"
+        "Education"
+        "ComputerScience"
+        "DataVisualization"
+        "Engineering"
+        "Java"
+      ];
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share/java
