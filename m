From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "shticker-book-unwritten: pin to openssl_1_1"
Date: Fri, 13 Jan 2023 00:13:53 +0000
Message-ID: <210456.patch.4f16cd58e5b3@nixpkgs.nixlore.dev>
In-Reply-To: <210456@nixpkgs.nixlore.dev>
References: <210456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210456/commits/4f16cd58e5b3f59feee8e64a1ff39d39ac2c405a
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ceb1673ca7a187471ae071a6fb1af0b7cd070e72.

Seems fine after 653e881d1c2b340b4cbdc08ce6bf8a5e8ba5d7c2
---
 pkgs/games/shticker-book-unwritten/default.nix | 6 ++----
 pkgs/top-level/all-packages.nix                | 4 +---
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/shticker-book-unwritten/default.nix b/pkgs/games/shticker-book-unwritten/default.nix
index 651481a5a0db..aa02087a75aa 100644
--- a/pkgs/games/shticker-book-unwritten/default.nix
+++ b/pkgs/games/shticker-book-unwritten/default.nix
@@ -1,9 +1,7 @@
-{ buildFHSUserEnv, callPackage, lib, openssl }:
+{ buildFHSUserEnv, callPackage, lib }:
 let
 
-  shticker-book-unwritten-unwrapped = callPackage ./unwrapped.nix {
-    inherit openssl;
-  };
+  shticker-book-unwritten-unwrapped = callPackage ./unwrapped.nix { };
 
 in buildFHSUserEnv {
   name = "shticker_book_unwritten";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6387dbc3390e..bf494a41aa6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35099,9 +35099,7 @@ with pkgs;
 
   shattered-pixel-dungeon = callPackage ../games/shattered-pixel-dungeon { };
 
-  shticker-book-unwritten = callPackage ../games/shticker-book-unwritten {
-    openssl = openssl_1_1;
-  };
+  shticker-book-unwritten = callPackage ../games/shticker-book-unwritten { };
 
   sienna = callPackage ../games/sienna { };
 
