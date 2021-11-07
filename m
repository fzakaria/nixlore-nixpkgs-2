From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] uivonim: fix build after mkYarnPackage changes
Date: Sun, 07 Nov 2021 19:58:22 +0000
Message-ID: <145004.patch.d72f9cb838a4@nixpkgs.nixlore.dev>
In-Reply-To: <145004@nixpkgs.nixlore.dev>
References: <145004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145004/commits/d72f9cb838a47eee5f94369b6e73507ca17eaeb4
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/uivonim/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/uivonim/default.nix b/pkgs/applications/editors/uivonim/default.nix
index 0a04ddb7be5b..418f691ad085 100644
--- a/pkgs/applications/editors/uivonim/default.nix
+++ b/pkgs/applications/editors/uivonim/default.nix
@@ -1,4 +1,4 @@
-{ lib, mkYarnPackage, fetchFromGitHub, electron, makeWrapper }:
+{ lib, mkYarnPackage, fetchFromGitHub, electron, makeWrapper, writeShellScriptBin, yarnSetupHook }:
 
 mkYarnPackage rec {
   pname = "uivonim";
@@ -18,22 +18,14 @@ mkYarnPackage rec {
   yarnLock = ./yarn.lock;
   yarnNix = ./yarn.nix;
 
-  yarnPreBuild = ''
-    # workaround for missing opencollective-postinstall
-    mkdir -p $TMPDIR/bin
-    touch $TMPDIR/bin/opencollective-postinstall
-    chmod +x $TMPDIR/bin/opencollective-postinstall
-    export PATH=$PATH:$TMPDIR/bin
-
-    export ELECTRON_SKIP_BINARY_DOWNLOAD=1
-  '';
+  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
   # We build (= webpack) uivonim in a separate package,
   # because this requires devDependencies that we do not
   # wish to bundle (because they add 250M to the closure size).
   build = mkYarnPackage {
     name = "uivonim-build-${version}";
-    inherit version src packageJSON yarnLock yarnNix yarnPreBuild distPhase;
+    inherit version src packageJSON yarnLock yarnNix distPhase nativeBuildInputs ELECTRON_SKIP_BINARY_DOWNLOAD;
 
     yarnFlags = [ "--offline" ];
 
@@ -49,7 +41,10 @@ mkYarnPackage rec {
   # The --production flag disables the devDependencies.
   yarnFlags = [ "--offline" "--production" ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    (writeShellScriptBin "opencollective-postinstall" "exit 0")
+  ];
 
   postInstall = ''
     dir=$out/libexec/uivonim/node_modules/uivonim/
