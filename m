From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 85/90] Skip the use of `tar`
Date: Mon, 28 Nov 2022 19:50:12 +0000
Message-ID: <203499.patch.34e0996c0d23@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/34e0996c0d230028812a360da9107015640d3800
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can store the `dist` directory decompressed, which
speeds up the dist export/import

This potentially requires more disk space *but* by storing
the files unpacked it may actually improve disk utilization
in some cases if `auto-optimise-store` is enabled by
permitting deduplication of `dist` files.
---
 .../haskell-modules/generic-builder.nix       | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index ccd16c752620..e0ea285d0046 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -317,7 +317,8 @@ stdenv.mkDerivation ({
 
   prePhases = ["setupCompilerEnvironmentPhase"];
   preConfigurePhases = ["compileBuildDriverPhase"];
-  preInstallPhases = ["haddockPhase"];
+  preInstallPhases =
+    ["haddockPhase"] ++ optional enableSeparateDistOutput "installDistPhase";
 
   inherit src;
 
@@ -465,8 +466,11 @@ stdenv.mkDerivation ({
 
   buildPhase =
     optionalString (previousBuild != null) ''
-      mkdir -p dist/build
-      tar --extract --gzip --directory dist/build --file ${previousBuild.dist}
+      mkdir -p dist;
+      rm -r dist/build
+      cp -r ${previousBuild.dist} dist/build
+      find dist/build -exec chmod u+w {} +
+      find dist/build -exec touch -d '1970-01-01T00:00:00Z' {} +
     ''
     + ''
       runHook preBuild
@@ -551,12 +555,18 @@ stdenv.mkDerivation ({
     mkdir -p $doc
     ''}
     ${optionalString enableSeparateDataOutput "mkdir -p $data"}
-    ${optionalString enableSeparateDistOutput ''
-    tar --create --gzip --mtime='1970-01-01T00:00:00Z' --file "$dist" --directory dist/build .
-    ''}
+
     runHook postInstall
   '';
 
+  ${if enableSeparateDistOutput then "installDistPhase" else null} = ''
+    runHook preInstallDist
+
+    cp -r dist/build $dist
+
+    runHook postInstallDist
+  '';
+
   passthru = passthru // rec {
 
     inherit pname version;
