From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-code: revert #213056
Date: Sun, 29 Jan 2023 02:43:17 +0000
Message-ID: <213283.patch.128f22f9d8c1@nixpkgs.nixlore.dev>
In-Reply-To: <213283@nixpkgs.nixlore.dev>
References: <213283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213283/commits/128f22f9d8c1c1482839bd107f40006c53787e9c
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/fira-code/default.nix | 32 ++++++++++++---------------
 pkgs/data/fonts/fira-code/symbols.nix | 28 ++++++++++-------------
 2 files changed, 26 insertions(+), 34 deletions(-)

diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
index 1ba15dadb112..f1eb2184266f 100644
--- a/pkgs/data/fonts/fira-code/default.nix
+++ b/pkgs/data/fonts/fira-code/default.nix
@@ -1,24 +1,14 @@
-{ lib, stdenvNoCC, fetchzip }:
+# when changing this expression convert it from 'fetchzip' to 'stdenvNoCC.mkDerivation'
+{ lib, fetchzip }:
 
-stdenvNoCC.mkDerivation rec {
-  pname = "fira-code";
+let
   version = "6.2";
+in (fetchzip {
+  name = "fira-code-${version}";
 
-  src = fetchzip {
-    url = "https://github.com/tonsky/FiraCode/releases/download/${version}/Fira_Code_v${version}.zip";
-    stripRoot = false;
-    hash = "sha256-UHOwZL9WpCHk6vZaqI/XfkZogKgycs5lWg1p0XdQt0A=";
-  };
+  url = "https://github.com/tonsky/FiraCode/releases/download/${version}/Fira_Code_v${version}.zip";
 
-  # only extract the variable font because everything else is a duplicate
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts
-    cp variable_ttf/*-VF.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  sha256 = "0l02ivxz3jbk0rhgaq83cqarqxr07xgp7n27l0fh8fbgxwi52djl";
 
   meta = with lib; {
     homepage = "https://github.com/tonsky/FiraCode";
@@ -32,4 +22,10 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ maintainers.rycee ];
     platforms = platforms.all;
   };
-}
+}).overrideAttrs (_: {
+  # only extract the variable font because everything else is a duplicate
+  postFetch = ''
+    mkdir -p $out/share/fonts
+    unzip -j $downloadedFile '*-VF.ttf' -d $out/share/fonts/truetype
+  '';
+})
diff --git a/pkgs/data/fonts/fira-code/symbols.nix b/pkgs/data/fonts/fira-code/symbols.nix
index 35d51bb340c9..3d8c5bf3428f 100644
--- a/pkgs/data/fonts/fira-code/symbols.nix
+++ b/pkgs/data/fonts/fira-code/symbols.nix
@@ -1,21 +1,12 @@
-{ lib, stdenvNoCC, fetchzip }:
+# when changing this expression convert it from 'fetchzip' to 'stdenvNoCC.mkDerivation'
+{ lib, fetchzip }:
 
-stdenvNoCC.mkDerivation {
-  pname = "fira-code-symbols";
-  version = "20160811";
+(fetchzip {
+  name = "fira-code-symbols-20160811";
 
-  src = fetchzip {
-    url = "https://github.com/tonsky/FiraCode/files/412440/FiraCode-Regular-Symbol.zip";
-    hash = "sha256-7y51blEn0Osf8azytK08zJgtfVX/CIWQkiOoRzYKIa4=";
-  };
-
-  installPhase = ''
-    runHook preInstall
+  url = "https://github.com/tonsky/FiraCode/files/412440/FiraCode-Regular-Symbol.zip";
 
-    install -Dm644 *.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
+  sha256 = "19krsp22rin74ix0i19v4bh1c965g18xkmz1n55h6n6qimisnbkm";
 
   meta = with lib; {
     description = "FiraCode unicode ligature glyphs in private use area";
@@ -28,4 +19,9 @@ stdenvNoCC.mkDerivation {
     maintainers = [ maintainers.Profpatsch ];
     homepage = "https://github.com/tonsky/FiraCode/issues/211#issuecomment-239058632";
   };
-}
+}).overrideAttrs (_: {
+  postFetch = ''
+    mkdir -p $out/share/fonts
+    unzip -j $downloadedFile -d $out/share/fonts/opentype
+  '';
+})
