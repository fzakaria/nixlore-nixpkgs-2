From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] sierra-gtk-theme: replace duplicate files with hardlinks
Date: Tue, 11 Jan 2022 14:49:28 +0000
Message-ID: <154574.patch.3739c52a6077@nixpkgs.nixlore.dev>
In-Reply-To: <154574@nixpkgs.nixlore.dev>
References: <154574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154574/commits/3739c52a6077e4e8e0d96df2b3cc4b4fa87b71fa
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/sierra/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/data/themes/sierra/default.nix b/pkgs/data/themes/sierra/default.nix
index 93983f87f377..fb960d843abd 100644
--- a/pkgs/data/themes/sierra/default.nix
+++ b/pkgs/data/themes/sierra/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , gdk-pixbuf
 , gtk-engine-murrine
+, jdupes
 , librsvg
 , libxml2
 }:
@@ -19,6 +20,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    jdupes
     libxml2
   ];
 
@@ -33,9 +35,16 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
+
     patchShebangs .
+
     mkdir -p $out/share/themes
     name= ./install.sh --dest $out/share/themes
+
+    # Replace duplicate files with hardlinks to the first file in each
+    # set of duplicates, reducing the installed size in about 79%
+    jdupes -L -r $out/share
+
     runHook postInstall
   '';
 
