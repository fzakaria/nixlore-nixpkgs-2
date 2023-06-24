From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] doc-support: don't expose locationsXml
Date: Sat, 24 Jun 2023 20:36:03 +0000
Message-ID: <239636.patch.b521f451a3b2@nixpkgs.nixlore.dev>
In-Reply-To: <239636@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636/commits/b521f451a3b2dcee1c72cd11a87d14249b125ce9
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nothing except function docs uses this, so we need not expose it. we'll
be reworking this entire section of the build anyway, with the target of
breaking up doc-support as it is now.
---
 doc/doc-support/default.nix           | 4 +---
 doc/doc-support/lib-function-docs.nix | 9 +++++++--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index cfa7cbdc8283..b1d55c10e82b 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -18,8 +18,7 @@ let
     { name = "cli"; description = "command-line serialization functions"; }
   ];
 
-  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets; };
-  functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs libsets; };
+  functionDocs = import ./lib-function-docs.nix { inherit pkgs nixpkgs libsets; };
   version = pkgs.lib.version;
 
   epub-xsl = pkgs.writeText "epub.xsl" ''
@@ -69,7 +68,6 @@ in pkgs.runCommand "doc-support" {}
   mkdir result
   (
     cd result
-    ln -s ${locationsXml} ./function-locations.xml
     ln -s ${functionDocs} ./function-docs
     ln -s ${optionsDoc.optionsDocBook} ./config-options.docbook.xml
 
diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index cf218fa70401..1d9a056c529f 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -1,8 +1,13 @@
 # Generates the documentation for library functions via nixdoc.
 
-{ pkgs, locationsXml, libsets }:
+{ pkgs, nixpkgs, libsets }:
 
-with pkgs; stdenv.mkDerivation {
+with pkgs;
+
+let
+  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets; };
+in
+stdenv.mkDerivation {
   name = "nixpkgs-lib-docs";
   src = ../../lib;
 
