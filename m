From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adding Posit to mirrors.nix
Date: Sat, 25 Mar 2023 03:09:56 +0000
Message-ID: <222993.patch.3f3265b7ebb5@nixpkgs.nixlore.dev>
In-Reply-To: <222993@nixpkgs.nixlore.dev>
References: <222993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222993/commits/3f3265b7ebb5adb8a4cfb323069a2444aeb96020
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 5 +++++
 pkgs/development/r-modules/default.nix  | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 3a765089bd2e..6c6c2d81b973 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -160,6 +160,11 @@
     "https://jaist.dl.sourceforge.jp/"
   ];
 
+  # Posit mirrors
+  posit = [
+    "https://packagemanager.rstudio.com/"
+  ];
+
   # PostgreSQL
   postgresql = [
     "https://ftp.postgresql.org/pub/"
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7c67bbd2f2c6..095c8c74e2bb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -70,7 +70,7 @@ let
   deriveCran = mkDerive {
     mkHomepage = {name, snapshot, ...}: "https://cran.r-project.org/${snapshot}/web/packages/${name}/";
     mkUrls = {name, version, snapshot}: [
-      "https://packagemanager.rstudio.com/cran/${snapshot}/src/contrib/${name}_${version}.tar.gz"
+      "mirror://posit/cran/${snapshot}/src/contrib/${name}_${version}.tar.gz"
     ];
   };
 
