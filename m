From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc/lib-functions: preserve libsets order
Date: Sun, 11 Dec 2022 16:12:34 +0000
Message-ID: <205643.patch.ce952286ca8a@nixpkgs.nixlore.dev>
In-Reply-To: <205643@nixpkgs.nixlore.dev>
References: <205643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205643/commits/ce952286ca8a37e8c63d9627aec2f0dc2c2913f2
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/default.nix                | 26 +++++++++++-----------
 doc/doc-support/lib-function-docs.nix      |  4 ++--
 doc/doc-support/lib-function-locations.nix |  2 +-
 3 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index d8ac4a6787b2..c55df4ce870e 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -3,19 +3,19 @@ let
   inherit (pkgs) lib;
   inherit (lib) hasPrefix removePrefix;
 
-  libsets = {
-    asserts = "Assert functions";
-    attrsets = "Attribute-set functions";
-    strings = "String manipulation functions";
-    versions = "Version string functions";
-    trivial = "Miscellaneous functions";
-    lists = "List manipulation functions";
-    debug = "Debugging functions";
-    options = "NixOS / nixpkgs option handling";
-    filesystem = "Filesystem functions";
-    sources = "Source filtering functions";
-    cli = "Command-line serialization functions";
-  };
+  libsets = [
+    { name = "asserts"; description = "Assert functions"; }
+    { name = "attrsets"; description = "Attribute-set functions"; }
+    { name = "strings"; description = "String manipulation functions"; }
+    { name = "versions"; description = "Version string functions"; }
+    { name = "trivial"; description = "Miscellaneous functions"; }
+    { name = "lists"; description = "List manipulation functions"; }
+    { name = "debug"; description = "Debugging functions"; }
+    { name = "options"; description = "NixOS / nixpkgs option handling"; }
+    { name = "filesystem"; description = "Filesystem functions"; }
+    { name = "sources"; description = "Source filtering functions"; }
+    { name = "cli"; description = "Command-line serialization functions"; }
+  ];
 
   locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets; };
   functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs libsets; };
diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index a11de1a9f6f1..d3d90d98c981 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -20,9 +20,9 @@ with pkgs; stdenv.mkDerivation {
     <root xmlns:xi="http://www.w3.org/2001/XInclude">
     EOF
 
-    ${lib.concatStrings (lib.mapAttrsToList (name: description: ''
+    ${lib.concatMapStrings ({ name, description }: ''
       docgen ${name} ${lib.escapeShellArg description}
-    '') libsets)}
+    '') libsets}
 
     echo "</root>" >> "$out/index.xml"
 
diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
index 7db176256e0a..ae1123c63ad3 100644
--- a/doc/doc-support/lib-function-locations.nix
+++ b/doc/doc-support/lib-function-locations.nix
@@ -16,7 +16,7 @@ let
         subsetname = subsetname;
         functions = libDefPos toplib.${subsetname};
       })
-      (builtins.attrNames libsets);
+      (builtins.map (x: x.name) libsets);
 
   nixpkgsLib = pkgs.lib;
 
