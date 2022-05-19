From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make getExe (writeScript x y) work
Date: Thu, 19 May 2022 21:38:43 +0000
Message-ID: <173675.patch.df0e96bfc87b@nixpkgs.nixlore.dev>
In-Reply-To: <173675@nixpkgs.nixlore.dev>
References: <173675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173675/commits/df0e96bfc87b5255bd3ca6fda9a08500a05a88be
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix                            | 2 +-
 pkgs/build-support/trivial-builders.nix | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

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
index c889b3865f65..62902bf60954 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -69,11 +69,14 @@ rec {
     # name of the resulting derivation
     # TODO(@Artturin): enable strictDeps always
     }: buildCommand:
-    stdenv.mkDerivation ({
+    stdenv.mkDerivation (finalAttrs: {
       enableParallelBuilding = true;
       inherit buildCommand name;
       passAsFile = [ "buildCommand" ]
         ++ (derivationArgs.passAsFile or []);
+      passthru = lib.optionalAttrs (finalAttrs.executable or false == true) {
+        exe = finalAttrs.finalPackage + finalAttrs.destination or "";
+      };
     }
     // (lib.optionalAttrs runLocal {
           preferLocalBuild = true;
