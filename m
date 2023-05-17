From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] phpPackages.psalm: use `buildComposerProject` builder
Date: Wed, 17 May 2023 15:30:04 +0000
Message-ID: <232450.patch.d6f96d26b33e@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/d6f96d26b33e2e58e014c0fee1a47ecfcdc6fb63
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/psalm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index 6edb8a89956f..34b8a0c3a44a 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -14,7 +14,7 @@ php.buildComposerProject (finalAttrs: {
   # TODO: Open a PR against https://github.com/sebastianbergmann/phpunit
   # Missing `composer.lock` from the repository.
   composerLock = ./composer.lock;
-  vendorHash = "sha256-f4hlAaEah6u9FJ6/G7pj7pHLVnP0oAGFhdZLKpNqdQ8=";
+  vendorHash = "sha256-RkNzRWYByPs8OGPDx7WbZP+LpO56Aj7zYqP4tE5VQs8=";
 
   meta = {
     changelog = "https://github.com/vimeo/psalm/releases/tag/${finalAttrs.version}";
@@ -22,5 +22,6 @@ php.buildComposerProject (finalAttrs: {
     license = lib.licenses.mit;
     homepage = "https://github.com/vimeo/psalm";
     maintainers = lib.teams.php.members;
+    platforms = lib.platforms.all;
   };
 })
