From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] phpPackages.phpstan: use `buildComposerProject` builder
Date: Wed, 17 May 2023 15:30:05 +0000
Message-ID: <232450.patch.400f89aa4261@nixpkgs.nixlore.dev>
In-Reply-To: <232450@nixpkgs.nixlore.dev>
References: <232450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232450/commits/400f89aa426134741e5c843bc8db2d2f6a73f189
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phpstan/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/phpstan/default.nix b/pkgs/development/php-packages/phpstan/default.nix
index 2a59954f979c..978d7a0b617b 100644
--- a/pkgs/development/php-packages/phpstan/default.nix
+++ b/pkgs/development/php-packages/phpstan/default.nix
@@ -11,7 +11,7 @@ php.buildComposerProject (finalAttrs: {
     hash = "sha256-Br8NTcLtkC0h64O9wlPrqqdv8IGl/kWkKgfan977epg=";
   };
 
-  vendorHash = "sha256-dQk2B+n2RS7a+DW0XUmpOu6PhlSK5eDS72R5szZx4Bo=";
+  vendorHash = "sha256-rZv0K/RDUvDi7OcRC32GipF9Tq2Ci7nsydisN1p6OQE=";
 
   meta = with lib; {
     changelog = "https://github.com/phpstan/phpstan/releases/tag/${finalAttrs.version}";
@@ -26,5 +26,6 @@ php.buildComposerProject (finalAttrs: {
     license = licenses.mit;
     homepage = "https://github.com/phpstan/phpstan";
     maintainers = teams.php.members;
+    platforms = lib.platforms.all;
   };
 })
