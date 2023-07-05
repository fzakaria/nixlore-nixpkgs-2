From: "Chris Mills" <7100370+chriscoffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add chriscoffee as maintainers
Date: Wed, 05 Jul 2023 11:13:09 +0000
Message-ID: <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
In-Reply-To: <241666@nixpkgs.nixlore.dev>
References: <241666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241666/commits/cc81b16847d222747481dfeae45074443904ada0
X-GitHub-Login: chriscoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   |  7 ++++++-
 pkgs/data/fonts/lilex/default.nix | 15 +++++++--------
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 118a6ef61e4a..0e788cade895 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3034,6 +3034,12 @@
     githubId = 538538;
     name = "Bryan Richter";
   };
+  chriscoffee = {
+    email = "millscj01@gmail.com";
+    github = "chriscoffee";
+    githubId = 7100370;
+    name = "Chris Mills";
+  };
   chrisjefferson = {
     email = "chris@bubblescope.net";
     github = "ChrisJefferson";
@@ -19000,6 +19006,5 @@
     githubId = 	59917878;
     name = "Mathias Zhang";
   };
-
 }
 /* Keep the list alphabetically sorted. */
diff --git a/pkgs/data/fonts/lilex/default.nix b/pkgs/data/fonts/lilex/default.nix
index 43aa54abcf29..778a808e238c 100644
--- a/pkgs/data/fonts/lilex/default.nix
+++ b/pkgs/data/fonts/lilex/default.nix
@@ -1,12 +1,12 @@
 { lib, stdenvNoCC, fetchzip }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lilex";
   version = "2.200";
 
   src = fetchzip {
-    url = "https://github.com/mishamyrt/Lilex/releases/download/${version}/Lilex.zip";
-    sha256 = "sha256-MPQfqCMFMjcAlMos1o4bC+I+cvQYwr2TjI4Q03QeuaQ=";
+    url = "https://github.com/mishamyrt/Lilex/releases/download/${finalAttrs.version}/Lilex.zip";
+    hash = "sha256-MPQfqCMFMjcAlMos1o4bC+I+cvQYwr2TjI4Q03QeuaQ=";
     stripRoot = false;
   };
 
@@ -21,14 +21,13 @@ stdenvNoCC.mkDerivation rec {
 
   meta = {
     description = "Open source programming font";
+    homepage = "https://github.com/mishamyrt/Lilex";
+    license = lib.licenses.ofl;
     longDescription = ''
       Lilex is the modern programming font containing a set of ligatures for
       common programming multi-character combinations.
     '';
-    homepage = "https://github.com/mishamyrt/Lilex";
-
-    license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ chriscoffee ];
-    platforms = lib.platforms; all;
+    platforms = lib.platforms.all;
   };
-}
+})
