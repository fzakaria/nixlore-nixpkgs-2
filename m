From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] languagetool: allow adding custom wordlists
Date: Mon, 20 Feb 2023 14:11:26 +0000
Message-ID: <217318.patch.848761bf2881@nixpkgs.nixlore.dev>
In-Reply-To: <217318@nixpkgs.nixlore.dev>
References: <217318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217318/commits/848761bf2881be360857f3cbcab4fa5388ba44dc
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/languagetool/default.nix | 27 ++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
index ed4543140e86..433defb629a8 100644
--- a/pkgs/tools/text/languagetool/default.nix
+++ b/pkgs/tools/text/languagetool/default.nix
@@ -1,5 +1,22 @@
-{ lib, stdenv, fetchzip, jre, makeWrapper, nixosTests }:
-
+{ lib
+, stdenv
+, fetchzip
+, jre
+, makeWrapper
+, nixosTests
+, writeTextFile
+, extraSpelling ? { } # Custom spelling { en = ["multithreading" "quadtree"]; global=["Nixos"];}
+}:
+let
+  mkSpellFile = lang: data: writeTextFile {
+    name = "spelling_custom_" + lang + ".txt";
+    text = builtins.concatStringsSep "\n" data;
+  };
+  mkCustomSpellPath = lang: "$out/share/org/languagetool/resource/" +
+    (if lang == "global" then "spelling_global.txt"
+    else "${lang}/hunspell/spelling_custom.txt");
+  attrValuesAsLines = set: builtins.concatStringsSep "\n" (builtins.attrValues set);
+in
 stdenv.mkDerivation rec {
   pname = "LanguageTool";
   version = "6.3";
@@ -25,6 +42,12 @@ stdenv.mkDerivation rec {
     makeWrapper ${jre}/bin/java $out/bin/languagetool-http-server \
       --add-flags "-cp $out/share/languagetool-server.jar org.languagetool.server.HTTPServer"
 
+
+    ${ attrValuesAsLines (builtins.mapAttrs (lang: data: ''
+      mkdir -p $(dirname ${mkCustomSpellPath lang}) # Ensure dir for custom spell exist
+      ln -f -s ${mkSpellFile lang data} ${mkCustomSpellPath lang} # symlink to spellfile
+    '') extraSpelling) }
+
     runHook postInstall
   '';
 
