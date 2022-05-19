From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make getExe (writeScript x y) work
Date: Thu, 19 May 2022 17:30:53 +0000
Message-ID: <173652.patch.ecc3fa94ae0a@nixpkgs.nixlore.dev>
In-Reply-To: <173652@nixpkgs.nixlore.dev>
References: <173652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173652/commits/ecc3fa94ae0adc568ab3cd7bb02609271cb14d36
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix                            | 2 +-
 pkgs/build-support/trivial-builders.nix | 8 ++++++--
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 74b94211552b..7dbba4eadeaa 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -139,5 +139,5 @@ rec {
        => "/nix/store/am9ml4f4ywvivxnkiaqwr0hyxka1xjsf-mustache-go-1.3.0/bin/mustache"
   */
   getExe = x:
-    "${lib.getBin x}/bin/${x.meta.mainProgram or (lib.getName x)}";
+    x.exe or "${lib.getBin x}/bin/${x.meta.mainProgram or (lib.getName x)}";
 }
diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 57c439fc0eb5..d228df0762b7 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -112,7 +112,7 @@ rec {
     , checkPhase ? ""    # syntax checks, e.g. for scripts
     , meta ? { }
     }:
-    runCommand name
+    (runCommand name
       { inherit text executable checkPhase meta;
         passAsFile = [ "text" ];
         # Pointless to do this on a remote machine.
@@ -132,7 +132,11 @@ rec {
         eval "$checkPhase"
 
         (test -n "$executable" && chmod +x "$target") || true
-      '';
+      '').overrideAttrs(finalAttrs: prevAttrs: {
+        passthru = lib.optionalAttrs finalAttrs.executable {
+          exe = finalAttrs.finalPackage + destination;
+        };
+      });
 
   /*
    * Writes a text file to nix store with no optional parameters available.
