From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/30] work in progress
Date: Thu, 04 May 2023 20:51:46 +0000
Message-ID: <229969.patch.2f26211a4f06@nixpkgs.nixlore.dev>
In-Reply-To: <229969@nixpkgs.nixlore.dev>
References: <229969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229969/commits/2f26211a4f064d604d4c8490a89d3a0164bed490
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/build-composer-project.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
index 511f441e8852..3e00027c41eb 100644
--- a/pkgs/build-support/php/build-composer-project.nix
+++ b/pkgs/build-support/php/build-composer-project.nix
@@ -10,7 +10,7 @@ let
   in {
     nativeBuildInputs = (previousAttrs.nativeBuildInputs or []) ++ [
       composer
-      phpDrv.composerHooks.composerInstallHook
+      phpDrv.composerHooks.composerSetupHook
     ];
 
     buildInputs = (previousAttrs.buildInputs or []) ++ [
@@ -52,9 +52,8 @@ let
           then (builtins.readFile content)
           else (builtins.toJSON content));
 
-    composerVendorCache = phpDrv.mkComposerVendorCache {
-      inherit composer composerLock;
-      inherit (finalAttrs) vendorHash src patches version composerOverrides pname;
+    composerDeps = phpDrv.composerHooks.fetchComposerDeps {
+      inherit (finalAttrs) src;
     };
 
     meta = previousAttrs.meta // {
