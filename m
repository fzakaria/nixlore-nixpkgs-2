From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/90] Add an `installDist` phase
Date: Mon, 28 Nov 2022 19:50:13 +0000
Message-ID: <203499.patch.d8db72f5e759@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/d8db72f5e759809f34fe3d89070edc66967cffdf
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… which is disabled by default

The motivation for this is to bring the behavior of
`enableSeparateDistOutput` more in line with the other
options where it doesn't change *whether* or not something
is exported, but rather *where* it is exported.

Now `installDist` controls whether or not the `dist`
directory is exported.

Based on this discussion:

https://github.com/NixOS/nixpkgs/pull/203499/files#r1034150076
---
 .../haskell-modules/generic-builder.nix       | 13 +++--
 .../haskell-modules/lib/compose.nix           | 56 ++++++++++---------
 2 files changed, 38 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index e0ea285d0046..9af1f1deec9e 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -26,6 +26,7 @@ in
 , doBenchmark ? false
 , doHoogle ? true
 , doHaddockQuickjump ? doHoogle && lib.versionAtLeast ghc.version "8.6"
+, doInstallDist ? false
 , editedCabalFile ? null
 # aarch64 outputs otherwise exceed 2GB limit
 , enableLibraryProfiling ? !(ghc.isGhcjs or stdenv.targetPlatform.isAarch64 or false)
@@ -318,7 +319,7 @@ stdenv.mkDerivation ({
   prePhases = ["setupCompilerEnvironmentPhase"];
   preConfigurePhases = ["compileBuildDriverPhase"];
   preInstallPhases =
-    ["haddockPhase"] ++ optional enableSeparateDistOutput "installDistPhase";
+    ["haddockPhase"] ++ optional doInstallDist "installDistPhase";
 
   inherit src;
 
@@ -468,7 +469,7 @@ stdenv.mkDerivation ({
     optionalString (previousBuild != null) ''
       mkdir -p dist;
       rm -r dist/build
-      cp -r ${previousBuild.dist} dist/build
+      cp -r ${previousBuild}/dist/build dist/build
       find dist/build -exec chmod u+w {} +
       find dist/build -exec touch -d '1970-01-01T00:00:00Z' {} +
     ''
@@ -559,10 +560,14 @@ stdenv.mkDerivation ({
     runHook postInstall
   '';
 
-  ${if enableSeparateDistOutput then "installDistPhase" else null} = ''
+  ${if doInstallDist then "installDistPhase" else null} = ''
     runHook preInstallDist
 
-    cp -r dist/build $dist
+    installDistDir=${if enableSeparateDistOutput then "$dist" else "$out"}
+
+    mkdir -p $installDistDir/dist
+
+    cp -r dist/build $installDistDir/dist
 
     runHook postInstallDist
   '';
diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 5fcce036c943..d5f115a6ef92 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -489,33 +489,35 @@ rec {
         overrideCabal
           (old: {
             previousBuild =
-              overrideCabal
-              (old: {
-                enableSeparateDistOutput = true;
-                src =
-                  let
-                    srcAttributes =
-                      if lib.isAttrs old.src
-                      then old.src
-                      else { url = old.src; };
-
-                    url = srcAttributes.url or null;
-                    name = srcAttributes.name or null;
-                    submodules = srcAttributes.fetchSubmodules or null;
-
-                  in
-                    builtins.fetchGit
-                      { ${ if name == null then null else "name" } = name;
-                        ${ if url == null then null else "url" } = url;
-                        ${ if submodules == null then null else "submodules" } = submodules;
-                        date =
-                          let
-                            now = builtins.currentTime;
-                          in
-                            "${toString ((now / interval) * interval)}";
-                      };
-              })
-              pkg;
+              (overrideCabal
+                (old: {
+                  doInstallDist = true;
+                  enableSeparateDistOutput = true;
+                  src =
+                    let
+                      srcAttributes =
+                        if lib.isAttrs old.src
+                        then old.src
+                        else { url = old.src; };
+
+                      url = srcAttributes.url or null;
+                      name = srcAttributes.name or null;
+                      submodules = srcAttributes.fetchSubmodules or null;
+
+                    in
+                      builtins.fetchGit
+                        { ${ if name == null then null else "name" } = name;
+                          ${ if url == null then null else "url" } = url;
+                          ${ if submodules == null then null else "submodules" } = submodules;
+                          date =
+                            let
+                              now = builtins.currentTime;
+                            in
+                              "${toString ((now / interval) * interval)}";
+                        };
+                })
+                pkg
+              ).dist;
           })
           pkg;
 }
