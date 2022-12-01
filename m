From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lib/trivial: add `manualRevision`
Date: Thu, 01 Dec 2022 20:43:16 +0000
Message-ID: <203994.patch.e9fe624505cb@nixpkgs.nixlore.dev>
In-Reply-To: <203994@nixpkgs.nixlore.dev>
References: <203994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203994/commits/e9fe624505cb6525be18852c7c53aa3542ce18f3
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variable is set to "master" on master and "release-YY.DD" on the
release branches so that the manual can link to the correct revision.
---
 doc/default.nix                            | 4 ++--
 doc/doc-support/default.nix                | 4 ++--
 doc/doc-support/lib-function-locations.nix | 6 ++----
 lib/trivial.nix                            | 4 ++++
 pkgs/top-level/release.nix                 | 2 +-
 5 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index ac382ec8519c..c6000c052676 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -1,7 +1,7 @@
-{ pkgs ? (import ./.. { }), nixpkgs ? { }}:
+{ pkgs ? import ./.. { } }:
 let
   lib = pkgs.lib;
-  doc-support = import ./doc-support { inherit pkgs nixpkgs; };
+  doc-support = import ./doc-support { inherit pkgs; };
 in pkgs.stdenv.mkDerivation {
   name = "nixpkgs-manual";
 
diff --git a/doc/doc-support/default.nix b/doc/doc-support/default.nix
index 429c7a5fbe80..b52e3e9e355d 100644
--- a/doc/doc-support/default.nix
+++ b/doc/doc-support/default.nix
@@ -1,9 +1,9 @@
-{ pkgs ? (import ../.. {}), nixpkgs ? { }}:
+{ pkgs ? import ../.. {} }:
 let
   inherit (pkgs) lib;
   inherit (lib) hasPrefix removePrefix;
 
-  locationsXml = import ./lib-function-locations.nix { inherit pkgs nixpkgs; };
+  locationsXml = import ./lib-function-locations.nix { inherit pkgs; };
   functionDocs = import ./lib-function-docs.nix { inherit locationsXml pkgs; };
   version = pkgs.lib.version;
 
diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
index 68edd2709854..a431b7aacdce 100644
--- a/doc/doc-support/lib-function-locations.nix
+++ b/doc/doc-support/lib-function-locations.nix
@@ -1,7 +1,5 @@
-{ pkgs ? (import ./.. { }), nixpkgs ? { }}:
+{ pkgs ? import ./.. { } }:
 let
-  revision = pkgs.lib.trivial.revisionWithDefault (nixpkgs.revision or "master");
-
   libDefPos = set:
     builtins.map
       (name: {
@@ -57,7 +55,7 @@ let
     [ "'"      ]
     [ "-prime" ];
 
-  urlPrefix = "https://github.com/NixOS/nixpkgs/blob/${revision}";
+  urlPrefix = "https://github.com/NixOS/nixpkgs/blob/${nixpkgsLib.trivial.manualRevision}";
   xmlstrings = (nixpkgsLib.strings.concatMapStrings
       ({ name, value }:
       ''
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 881974a15e05..8a10f0bb64f9 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -222,6 +222,10 @@ rec {
 
   nixpkgsVersion = builtins.trace "`lib.nixpkgsVersion` is deprecated, use `lib.version` instead!" version;
 
+  /* The revision to which the manual should link.
+     Set this to "release-YY.MM" after branch-off. */
+  manualRevision = "master";
+
   /* Determine whether the function is being called from inside a Nix
      shell.
 
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 61116328b29f..2a5aaaf3387b 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -35,7 +35,7 @@ let
 
       metrics = import ./metrics.nix { inherit pkgs nixpkgs; };
 
-      manual = import ../../doc { inherit pkgs nixpkgs; };
+      manual = import ../../doc { inherit pkgs; };
       lib-tests = import ../../lib/tests/release.nix { inherit pkgs; };
       pkgs-lib-tests = import ../pkgs-lib/tests { inherit pkgs; };
 
