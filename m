From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib/modules: Deprecate args and check
Date: Thu, 02 Dec 2021 18:32:35 +0000
Message-ID: <148315.patch.260b941dd0e7@nixpkgs.nixlore.dev>
In-Reply-To: <148315@nixpkgs.nixlore.dev>
References: <148315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148315/commits/260b941dd0e7e72cf9b87f36f92b7e60f38d661f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index b9f1b6359753..ee1aa16dbb04 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -101,6 +101,11 @@ rec {
                   check ? true
                 }:
     let
+      withWarnings = x:
+        lib.warnIf (evalModulesArgs?args) "The args argument to evalModules is deprecated. Please set config._module.args instead."
+        lib.warnIf (evalModulesArgs?check) "The check argument to evalModules is deprecated. Please set config._module.check instead."
+        x;
+
       legacyModules =
         optional (evalModulesArgs?args) {
           config = {
@@ -248,7 +253,7 @@ rec {
         inherit modules specialArgs;
       };
 
-      result = {
+      result = withWarnings {
         options = checked options;
         config = checked (removeAttrs config [ "_module" ]);
         _module = checked (config._module);
