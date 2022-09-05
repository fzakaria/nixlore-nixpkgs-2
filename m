From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsearch: 2021-06-23 -> 0.2.2
Date: Mon, 05 Sep 2022 14:21:22 +0000
Message-ID: <189860.patch.c358992d6956@nixpkgs.nixlore.dev>
In-Reply-To: <189860@nixpkgs.nixlore.dev>
References: <189860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189860/commits/c358992d69569a40c5f636c6cc208fb7bf90c20d
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fsearch/default.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/fsearch/default.nix b/pkgs/tools/misc/fsearch/default.nix
index a7b95f3efa63..6af61b122337 100644
--- a/pkgs/tools/misc/fsearch/default.nix
+++ b/pkgs/tools/misc/fsearch/default.nix
@@ -2,26 +2,26 @@
 , stdenv
 , fetchFromGitHub
 , gtk3
-, pcre
+, pcre2
 , glib
 , desktop-file-utils
 , meson
 , ninja
 , pkg-config
 , wrapGAppsHook
-, unstableGitUpdater
 , gettext
+, icu
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "fsearch";
-  version = "unstable-2021-06-23";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "cboxdoerfer";
-    repo = "fsearch";
-    rev = "9300cc03ab2f0cea3a70abb5477bda8b52c4afd1";
-    sha256 = "16qh2si48j113yhay5wawr7dvldks6jb32za41j2sng7n4ryw221";
+    repo = pname;
+    rev = version;
+    hash = "sha256-1nu6J5eHVpPHGXcFKHSnUhAJccxABBht5H2bpBx42og=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +36,8 @@ stdenv.mkDerivation {
   buildInputs = [
     glib
     gtk3
-    pcre
+    pcre2
+    icu
   ];
 
   preFixup = ''
@@ -44,10 +45,6 @@ stdenv.mkDerivation {
       --replace "Exec=fsearch" "Exec=$out/bin/fsearch"
   '';
 
-  passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/cboxdoerfer/fsearch.git";
-  };
-
   meta = with lib; {
     description = "A fast file search utility for Unix-like systems based on GTK+3";
     homepage = "https://github.com/cboxdoerfer/fsearch.git";
