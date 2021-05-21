From: "JL Euler" <Lithimlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inter: fix call structure
Date: Fri, 21 May 2021 12:42:51 +0000
Message-ID: <123894.patch.d31ab9605eca@nixpkgs.nixlore.dev>
In-Reply-To: <123894@nixpkgs.nixlore.dev>
References: <123894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123894/commits/d31ab9605eca7ac81586a7f8e476132247e97085
X-GitHub-Login: Lithimlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous addition to the package was faulty and led to errors.
This should now be fixed. I took `nerdfonts` as a reference.
---
 pkgs/data/fonts/inter/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/inter/default.nix b/pkgs/data/fonts/inter/default.nix
index f3c1a68c736c..c89ba6a4965e 100644
--- a/pkgs/data/fonts/inter/default.nix
+++ b/pkgs/data/fonts/inter/default.nix
@@ -1,4 +1,8 @@
-{ lib, fetchzip }:
+{ lib
+, fetchzip
+# select a font type to install.
+# Default is opentype with file extension '.otf'
+, type ? "opentype"}:
 
 let
   version = "3.18";
@@ -13,11 +17,6 @@ let
 
 in
 
-{ # select a font type to install.
-  # Default is opentype with file extension '.otf'
-  type ? "opentype"
-}:
-
 assert builtins.hasAttr type exts;
 assert builtins.hasAttr type hashes;
 
