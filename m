From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] phpunit: use `buildComposerProject` builder
Date: Wed, 17 May 2023 15:30:03 +0000
Message-ID: <232450.patch.29674e7c309e@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/29674e7c309e8f7dfa36fb0146407437070482be
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/phpunit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/phpunit/default.nix b/pkgs/development/tools/misc/phpunit/default.nix
index dccb1793c7da..8815c993485b 100644
--- a/pkgs/development/tools/misc/phpunit/default.nix
+++ b/pkgs/development/tools/misc/phpunit/default.nix
@@ -14,14 +14,14 @@ php.buildComposerProject (finalAttrs: {
   # TODO: Open a PR against https://github.com/sebastianbergmann/phpunit
   # Missing `composer.lock` from the repository.
   composerLock = ./composer.lock;
-  vendorHash = "sha256-AWCDfZk+BB5/0Gzs73Lcl/FztiKLbZFdRhU9aRZ1bPg=";
+  vendorHash = "sha256-O5ZstTitA/4KNwuAeJg2tS+ua9qsflzaRVf3k1NerBE=";
 
-  meta = with lib; {
+  meta = {
     description = "PHP Unit Testing framework";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     homepage = "https://phpunit.de";
     changelog = "https://github.com/sebastianbergmann/phpunit/blob/${finalAttrs.version}/ChangeLog-${lib.versions.majorMinor finalAttrs.version}.md";
-    maintainers = with maintainers; [ onny ] ++ teams.php.members;
-    platforms = platforms.all;
+    maintainers = [ lib.maintainers.onny ] ++ lib.teams.php.members;
+    platforms = lib.platforms.all;
   };
 })
