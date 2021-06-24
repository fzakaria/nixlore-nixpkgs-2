From: "Jacquin Mininger" <jacquin.mininger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell/generic-builder: add benchmarkPhase
Date: Thu, 24 Jun 2021 11:58:58 +0000
Message-ID: <128012.patch.e4a08e825168@nixpkgs.nixlore.dev>
In-Reply-To: <128012@nixpkgs.nixlore.dev>
References: <128012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128012/commits/e4a08e8251686c280938897d946e455ad3bc3f4d
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix            | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 2b2f23e20eaf..367838f43494 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -24,6 +24,8 @@ in
 , description ? null
 , doCheck ? !isCross && lib.versionOlder "7.4" ghc.version
 , doBenchmark ? false
+, benchmarkPhase ? null, preBenchmark ? null, postBenchmark ? null
+, benchTarget ? "", benchFlags ? ""
 , doHoogle ? true
 , doHaddockQuickjump ? doHoogle && lib.versionAtLeast ghc.version "8.6"
 , editedCabalFile ? null
@@ -301,7 +303,7 @@ stdenv.mkDerivation ({
 
   prePhases = ["setupCompilerEnvironmentPhase"];
   preConfigurePhases = ["compileBuildDriverPhase"];
-  preInstallPhases = ["haddockPhase"];
+  preInstallPhases = ["benchmarkPhase" "haddockPhase"];
 
   inherit src;
 
@@ -464,6 +466,12 @@ stdenv.mkDerivation ({
     runHook postCheck
   '';
 
+  benchmarkPhase = ''
+    runHook preBenchmark
+    ${setupCommand} bench ${benchTarget} ${benchFlags}
+    runHook postBenchmark
+  '';
+
   haddockPhase = ''
     runHook preHaddock
     ${optionalString (doHaddock && isLibrary) ''
@@ -677,7 +685,9 @@ stdenv.mkDerivation ({
 // optionalAttrs (args ? postConfigure)          { inherit postConfigure; }
 // optionalAttrs (args ? preBuild)               { inherit preBuild; }
 // optionalAttrs (args ? postBuild)              { inherit postBuild; }
-// optionalAttrs (args ? doBenchmark)            { inherit doBenchmark; }
+// optionalAttrs (args ? benchmarkPhase)         { inherit benchmarkPhase; }
+// optionalAttrs (args ? preBenchmark)           { inherit preBenchmark; }
+// optionalAttrs (args ? postBenchmark)          { inherit postBenchmark; }
 // optionalAttrs (args ? checkPhase)             { inherit checkPhase; }
 // optionalAttrs (args ? preCheck)               { inherit preCheck; }
 // optionalAttrs (args ? postCheck)              { inherit postCheck; }
