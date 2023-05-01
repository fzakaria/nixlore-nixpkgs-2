From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theme-obsidian2: 2.22 -> 2.23
Date: Mon, 01 May 2023 15:48:49 +0000
Message-ID: <229315.patch.82395e8e244d@nixpkgs.nixlore.dev>
In-Reply-To: <229315@nixpkgs.nixlore.dev>
References: <229315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229315/commits/82395e8e244d1741d1411b159750419a85f2594f
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update to version 2.23
- use stdenvNoCC
- replace duplicate files with symbolic links
---
 pkgs/data/themes/obsidian2/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/themes/obsidian2/default.nix b/pkgs/data/themes/obsidian2/default.nix
index a5bfac658b42..86b06f823535 100644
--- a/pkgs/data/themes/obsidian2/default.nix
+++ b/pkgs/data/themes/obsidian2/default.nix
@@ -1,21 +1,26 @@
 { lib
-, stdenv
+, stdenvNoCC
 , fetchurl
 , gtk-engine-murrine
+, jdupes
 , gitUpdater
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "theme-obsidian2";
-  version = "2.22";
+  version = "2.23";
 
   src = fetchurl {
     url = "https://github.com/madmaxms/theme-obsidian-2/releases/download/v${version}/obsidian-2-theme.tar.xz";
-    sha256 = "sha256-WvSlzCock0UMdvajHRBNHSugVMStR1FDt9vjzX5Kp8A=";
+    sha256 = "sha256-yJoMS5XrHlMss+rdJ+xLJx0F9Hs1Cc+MFk+xyhRXaf0=";
   };
 
   sourceRoot = ".";
 
+  nativeBuildInputs = [
+    jdupes
+  ];
+
   propagatedUserEnvPkgs = [
     gtk-engine-murrine
   ];
@@ -24,6 +29,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
     mkdir -p $out/share/themes
     cp -a Obsidian-2* $out/share/themes
+    jdupes --quiet --link-soft --recurse $out/share
     runHook postInstall
   '';
 
