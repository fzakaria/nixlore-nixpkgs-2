From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/57] Move intermediates under `share/haskell`
Date: Fri, 19 May 2023 23:46:53 +0000
Message-ID: <232914.patch.1535bd0c58e0@nixpkgs.nixlore.dev>
In-Reply-To: <232914@nixpkgs.nixlore.dev>
References: <232914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232914/commits/1535bd0c58e0f7a093bea8d15e37f0cc1a719db2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 877061dc8186..207025d98d71 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -314,6 +314,8 @@ let
       continue
     fi
   '';
+
+  intermediatesDir = "share/haskell/${ghc.version}/${pname}-${version}/dist";
 in lib.fix (drv:
 
 assert allPkgconfigDepends != [] -> pkg-config != null;
@@ -495,7 +497,7 @@ stdenv.mkDerivation ({
         ''
         mkdir -p dist;
         rm -r dist/build
-        cp -r ${previousIntermediates}/dist/build dist/build
+        cp -r ${previousIntermediates}/${intermediatesDir}/build dist/build
         find dist/build -exec chmod u+w {} +
         find dist/build -exec touch -d '1970-01-01T00:00:00Z' {} +
         ''
@@ -587,9 +589,10 @@ stdenv.mkDerivation ({
 
   ${if doInstallIntermediates then "installIntermediatesPhase" else null} = ''
     runHook preInstallIntermediates
-    installIntermediatesDir=${if enableSeparateIntermediatesOutput then "$intermediates" else "$out"}
-    mkdir -p $installIntermediatesDir/dist
-    cp -r dist/build $installIntermediatesDir/dist
+    intermediatesOutput=${if enableSeparateIntermediatesOutput then "$intermediates" else "$out"}
+    installIntermediatesDir="$intermediatesOutput/${intermediatesDir}"
+    mkdir -p "$installIntermediatesDir"
+    cp -r dist/build "$installIntermediatesDir"
     runHook postInstallIntermediates
   '';
 
