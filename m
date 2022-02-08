From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] php.extensions.sockets: Update patch for PHP 8.0.15 and 8.1.2.
Date: Tue, 08 Feb 2022 07:26:15 +0000
Message-ID: <158560.patch.3837738aa9b9@nixpkgs.nixlore.dev>
In-Reply-To: <158560@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560/commits/3837738aa9b90323338f4000d46a179130dcb57c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/8.0.nix | 5 ++---
 pkgs/top-level/php-packages.nix           | 8 ++++++--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/php/8.0.nix b/pkgs/development/interpreters/php/8.0.nix
index b34f5974ff4e..814a6ba390a7 100644
--- a/pkgs/development/interpreters/php/8.0.nix
+++ b/pkgs/development/interpreters/php/8.0.nix
@@ -2,10 +2,9 @@
 
 let
   base = callPackage ./generic.nix (_args // {
-    version = "8.0.14";
-    sha256 = "0jydl388mpysrrxa7h9sxf3fpp38mmygg9ryq8j7rb8p93giyf5v";
+    version = "8.0.15";
+    sha256 = "sha256-iBFxyQq6dG0o33aPPZn6MmGZnlBkFb5Mc1IHimT+Wdw=";
   });
-
 in
 base.withExtensions ({ all, ... }: with all; ([
   bcmath
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index cea65edb41fc..03a7223d35a0 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -545,10 +545,14 @@ lib.makeScope pkgs.newScope (self: with self; {
         {
           name = "sockets";
           doCheck = false;
-          patches = lib.optional (php.version == "8.1.2")
+          patches = lib.optional (php.version == "8.1.2" || php.version == "8.0.15")
+            # This patch fix compilation issues, see https://github.com/php/php-src/issues/7978
+            # The patch has been committed upstream and should not be required for upper versions of PHP.
             (fetchpatch {
+              name = "fix-bug-gh7978-socket-ext-compilation-errors.patch";
               url = "https://github.com/php/php-src/commit/07aaa34cd418c44f7bc653fafbf49f07fc71b2bf.patch";
-              sha256 = "sha256-EwVb09/zV2vJ8PuyLpKFCovxe6yKct0UBvishZaordM=";
+              excludes = [ "NEWS" ];
+              sha256 = "sha256-WCdHQIKBg24AWLAftHuCLZ+QqRVZXWdHFqZhmRSJ7+Y=";
             });
         }
         { name = "sodium"; buildInputs = [ libsodium ]; }
