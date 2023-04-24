From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Move intermediates under `share/haskell`
Date: Mon, 24 Apr 2023 17:35:21 +0000
Message-ID: <227985.patch.1535bd0c58e0@nixpkgs.nixlore.dev>
In-Reply-To: <227985@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985/commits/1535bd0c58e0f7a093bea8d15e37f0cc1a719db2
X-GitHub-Login: Gabriella439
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
 
