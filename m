From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symlinkJoin: use mkDerivation instead of runCommand
Date: Fri, 03 Sep 2021 14:46:28 +0000
Message-ID: <136597.patch.dcfd5b5523ff@nixpkgs.nixlore.dev>
In-Reply-To: <136597@nixpkgs.nixlore.dev>
References: <136597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136597/commits/dcfd5b5523ff97d5e33ce268ce5e80f1805a00d3
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/build-support/trivial-builders.nix | 30 ++++++++++++-------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index f06d2136b8c6..c0a7b3c677e5 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -313,27 +313,27 @@ rec {
    * as a easy way to build multiple derivations at once.
    */
   symlinkJoin =
-    args_@{ name
-         , paths
+    args_@{ paths
          , preferLocalBuild ? true
          , allowSubstitutes ? false
          , postBuild ? ""
          , ...
          }:
     let
-      args = removeAttrs args_ [ "name" "postBuild" ]
-        // {
-          inherit preferLocalBuild allowSubstitutes;
-          passAsFile = [ "paths" ];
-        }; # pass the defaults
-    in runCommand name args
-      ''
-        mkdir -p $out
-        for i in $(cat $pathsPath); do
-          ${lndir}/bin/lndir -silent $i $out
-        done
-        ${postBuild}
-      '';
+      defaultAttr = {
+        inherit preferLocalBuild allowSubstitutes;
+        dontUnpack = true;
+        passAsFile = [ "paths" ];
+        installPhase = ''
+          mkdir -p $out
+          for i in $(cat $pathsPath); do
+            ${lndir}/bin/lndir -silent $i $out
+          done
+          ${postBuild}
+        '';
+      }; # pass the defaults
+      args = (removeAttrs args_ [ "postBuild" ]) // defaultAttr;
+    in stdenvNoCC.mkDerivation args;
 
   /*
    * Quickly create a set of symlinks to derivations.
