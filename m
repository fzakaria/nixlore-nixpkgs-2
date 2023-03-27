From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Adjusted for linux and license format
Date: Mon, 27 Mar 2023 14:56:33 +0000
Message-ID: <223410.patch.f6c840a8f229@nixpkgs.nixlore.dev>
In-Reply-To: <223410@nixpkgs.nixlore.dev>
References: <223410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223410/commits/f6c840a8f2299239176ee00be794269c522bd039
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  5 +++++
 pkgs/tools/misc/tmpreaper/default.nix | 10 +++++-----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4eefe3bea0f5..7752340275f3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9305,6 +9305,11 @@
     github = "marius851000";
     githubId = 22586596;
   };
+  mar-jac = {
+    email = "mar.jacq0296@gmail.com";
+    github = "mar-jac";
+    githubId = 55053226";
+  };
   markbeep = {
     email = "mrkswrn@gmail.com";
     github = "markbeep";
diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index 6da8daf9fc15..6d5730c044c3 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, autoconf, automake }:
+{ stdenv, fetchurl, e2fsprogs }:
 
 stdenv.mkDerivation rec {
   pname = "tmpreaper";
@@ -8,12 +8,12 @@ stdenv.mkDerivation rec {
     sha256 = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
   };
 
+  buildInputs = [ e2fsprogs.dev ];
+
   meta = {
-    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
+    platforms = [ "x86_64-darwin" "aarch64-darwin" "x86_64-linux" "aarch64-darwin"];
     homepage = "https://packages.debian.org/sid/tmpreaper";
     description = "Clean up files in directories based on their age";
-    license = "GPL-2.0-only";
+    license = "lib.licenses.gpl2Only";
   };
-
-  buildInputs = [ autoconf automake ];
 }
