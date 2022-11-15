From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] matcha-gtk-theme: replace duplicate files with symlinks
Date: Tue, 15 Nov 2022 23:24:33 +0000
Message-ID: <201410.patch.8fec58738d21@nixpkgs.nixlore.dev>
In-Reply-To: <201410@nixpkgs.nixlore.dev>
References: <201410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201410/commits/8fec58738d21e7d4a7f63752ab66bab91123c054
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/matcha/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/data/themes/matcha/default.nix b/pkgs/data/themes/matcha/default.nix
index da9f3b9a9088..9fb68ecb2838 100644
--- a/pkgs/data/themes/matcha/default.nix
+++ b/pkgs/data/themes/matcha/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
+, jdupes
 , librsvg
 , gitUpdater
 }:
@@ -18,6 +19,10 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "Rx22O8C7kbYADxqJF8u6kdcQnXNA5aS+NWOnx/X4urY=";
   };
 
+  nativeBuildInputs = [
+    jdupes
+  ];
+
   buildInputs = [
     gdk-pixbuf
     librsvg
@@ -38,6 +43,7 @@ stdenvNoCC.mkDerivation rec {
     install -D -t $out/share/gtksourceview-3.0/styles src/extra/gedit/matcha.xml
     mkdir -p $out/share/doc/${pname}
     cp -a src/extra/firefox $out/share/doc/${pname}
+    jdupes --quiet --link-soft --recurse $out/share
     runHook postInstall
   '';
 
