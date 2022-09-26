From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/make-options-doc: Prefer building locally
Date: Mon, 26 Sep 2022 01:15:57 +0000
Message-ID: <192979.patch.df67b7738617@nixpkgs.nixlore.dev>
In-Reply-To: <192979@nixpkgs.nixlore.dev>
References: <192979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192979/commits/df67b7738617ed1ddcfbae879b77d222ee531d89
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builds are single threaded and sequential so they will not benefit much
from being built on big machine. Let’s avoid copying to a remote server
and then downloading back.
---
 nixos/lib/make-options-doc/default.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 43dbff0e68dd..e44a58f0b8ca 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -106,20 +106,27 @@ let
 in rec {
   inherit optionsNix;
 
-  optionsAsciiDoc = pkgs.runCommand "options.adoc" {} ''
+  optionsAsciiDoc = pkgs.runCommand "options.adoc" {
+    preferLocalBuild = true;
+  } ''
     ${pkgs.python3Minimal}/bin/python ${./generateAsciiDoc.py} \
       < ${optionsJSON}/share/doc/nixos/options.json \
       > $out
   '';
 
-  optionsCommonMark = pkgs.runCommand "options.md" {} ''
+  optionsCommonMark = pkgs.runCommand "options.md" {
+    preferLocalBuild = true;
+  } ''
     ${pkgs.python3Minimal}/bin/python ${./generateCommonMark.py} \
       < ${optionsJSON}/share/doc/nixos/options.json \
       > $out
   '';
 
   optionsJSON = pkgs.runCommand "options.json"
-    { meta.description = "List of NixOS options in JSON format";
+    {
+      preferLocalBuild = true;
+
+      meta.description = "List of NixOS options in JSON format";
       buildInputs = [
         pkgs.brotli
         (let
@@ -159,7 +166,11 @@ in rec {
   # Convert options.json into an XML file.
   # The actual generation of the xml file is done in nix purely for the convenience
   # of not having to generate the xml some other way
-  optionsXML = pkgs.runCommand "options.xml" {} ''
+  optionsXML = pkgs.runCommand "options.xml"
+    {
+      preferLocalBuild = true;
+    }
+    ''
     export NIX_STORE_DIR=$TMPDIR/store
     export NIX_STATE_DIR=$TMPDIR/state
     ${pkgs.nix}/bin/nix-instantiate \
@@ -168,7 +179,11 @@ in rec {
       > "$out"
   '';
 
-  optionsDocBook = pkgs.runCommand "options-docbook.xml" {} ''
+  optionsDocBook = pkgs.runCommand "options-docbook.xml"
+    {
+      preferLocalBuild = true;
+    }
+    ''
     optionsXML=${optionsXML}
     if grep /nixpkgs/nixos/modules $optionsXML; then
       echo "The manual appears to depend on the location of Nixpkgs, which is bad"
