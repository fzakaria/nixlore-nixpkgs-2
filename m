From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] phpPackages.dom: make patch conditional
Date: Thu, 01 Jul 2021 19:22:57 +0000
Message-ID: <128913.patch.0319a28db83c@nixpkgs.nixlore.dev>
In-Reply-To: <128913@nixpkgs.nixlore.dev>
References: <128913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128913/commits/0319a28db83c2bd0d4bf4a3e77a611c0dd5e9e62
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

corresponds to 4c424870e62a5095896b48a12e9903835f6a5e53, but we still
need the patch for php73
---
 pkgs/top-level/php-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index c59391ce2907..0ecd4e9b56b4 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -270,7 +270,7 @@ lib.makeScope pkgs.newScope (self: with self; {
       { name = "dba"; }
       { name = "dom";
         buildInputs = [ libxml2 ];
-        patches = [
+        patches = lib.optionals (lib.versionOlder php.version "7.4") [
           # https://github.com/php/php-src/pull/7030
           (fetchpatch {
             url = "https://github.com/php/php-src/commit/4cc261aa6afca2190b1b74de39c3caa462ec6f0b.patch";
@@ -280,7 +280,7 @@ lib.makeScope pkgs.newScope (self: with self; {
         ];
         # For some reason `patch` fails to remove these files correctly.
         # Since `postPatch` is already used in `mkExtension`, we have to make it here.
-        preCheck = ''
+        preCheck = lib.optionals (lib.versionOlder php.version "7.4") ''
           rm tests/bug43364.phpt
           rm tests/bug80268.phpt
         '';
