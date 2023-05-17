From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/35] phpPackages.composer: use `buildComposerProject` builder
Date: Wed, 17 May 2023 15:30:02 +0000
Message-ID: <232450.patch.f7fa017b7ba2@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/f7fa017b7ba205b8a81025a5e39f11319cd44368
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/composer/default.nix         | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 67d55033cb3a..db96fe7da4b8 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -29,12 +29,12 @@ php.buildComposerProject (finalAttrs: {
       runHook postInstall
     '';
 
-    meta = with lib; {
+    meta = {
       description = "Dependency Manager for PHP, shipped from the PHAR file";
-      license = licenses.mit;
+      license = lib.licenses.mit;
       homepage = "https://getcomposer.org/";
-      changelog = "https://github.com/composer/composer/releases/tag/${version}";
-      maintainers = with maintainers; [ offline ] ++ teams.php.members;
+      changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
+      maintainers = lib.teams.php.members;
     };
   });
 
@@ -45,13 +45,14 @@ php.buildComposerProject (finalAttrs: {
     hash = "sha256-eOZVJFa0GViO/jcFIonhJxAHD2DdpLOOmOPtqGMMl2w=";
   };
 
-  vendorHash = "sha256-gv6HMd6qDf1l2jtXdI9sqfWhcxlDknU2sudhGjq9Zyw=";
+  vendorHash = "sha256-3eYFONtwmHtr5LlZi3QqDOMUWUrW/aCIaI+mc7X2dIA=";
 
-  meta = with lib; {
+  meta = {
     description = "Dependency Manager for PHP";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://getcomposer.org/";
-    changelog = "https://github.com/composer/composer/releases/tag/${version}";
-    maintainers = with maintainers; [ offline ] ++ teams.php.members;
+    changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
+    maintainers = lib.teams.php.members;
+    platforms = lib.platforms.all;
   };
 })
