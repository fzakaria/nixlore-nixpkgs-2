From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Use `fetchFromGitHub` instead of `fetchurl`.
Date: Fri, 14 Jan 2022 14:08:52 +0000
Message-ID: <155012.patch.00dfa9d94e20@nixpkgs.nixlore.dev>
In-Reply-To: <155012@nixpkgs.nixlore.dev>
References: <155012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155012/commits/00dfa9d94e20f3b5da914dbe981801139993e1cf
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index bf2ff11158ec..349c97970e69 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -8,7 +8,7 @@ let
     , stdenv
     , nixosTests
     , tests
-    , fetchurl
+    , fetchFromGitHub
     , makeWrapper
     , symlinkJoin
     , writeText
@@ -296,8 +296,10 @@ let
                $dev/share/man/man1/
           '';
 
-          src = fetchurl {
-            url = "https://www.php.net/distributions/php-${version}.tar.bz2";
+          src = fetchFromGitHub {
+            owner = "php";
+            repo = "php-src";
+            rev = "php-${version}";
             inherit sha256;
           };
 
