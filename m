From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] firefox: 78.0.2 -> 79.0
Date: Wed, 05 Aug 2020 17:35:41 +0000
Message-ID: <94746.patch.74ddece7310b@nixpkgs.nixlore.dev>
In-Reply-To: <94746@nixpkgs.nixlore.dev>
References: <94746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94746/commits/74ddece7310bded051942631ac5b7ccdc6a00b45
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a4e0ee698965c2b200558a922b2995765a3f812)
---
 .../networking/browsers/firefox/common.nix           | 12 ++++++------
 .../networking/browsers/firefox/packages.nix         |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index bf57a36018d4..ece00ae80e96 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -19,6 +19,8 @@
 , nspr_latest
 , nss_latest
 , sqlite_3_31_1
+, rustPackages_1_44
+, rust-cbindgen_latest
 
 ### optionals
 
@@ -52,10 +54,6 @@
 , xcbuild, CoreMedia, ExceptionHandling, Kerberos, AVFoundation, MediaToolbox
 , CoreLocation, Foundation, AddressBook, libobjc, cups, rsync
 
-# dependencies requires for stable backports
-
-, rust-cbindgen_latest
-
 ## other
 
 # As stated by Sylvestre Ledru (@sylvestre) on Nov 22, 2017 at
@@ -103,6 +101,8 @@ nss_pkg = if lib.versionAtLeast ffversion "74" then nss_latest else nss;
 nspr_pkg = if lib.versionAtLeast ffversion "79" then nspr_latest else nspr;
 sqlite_pkg = if lib.versionAtLeast ffversion "74" then sqlite_3_31_1 else sqlite;
 rust-cbindgen_pkg = if lib.versionAtLeast ffversion "77" then rust-cbindgen_latest else rust-cbindgen;
+rustc_pkg = if lib.versionAtLeast ffversion "79" then rustPackages_1_44.rustc else rustc;
+cargo_pkg = if lib.versionAtLeast ffversion "79" then rustPackages_1_44.cargo else cargo;
 
 in
 
@@ -166,7 +166,7 @@ stdenv.mkDerivation ({
   nativeBuildInputs =
     [
       autoconf213
-      cargo
+      cargo_pkg
       gnused
       llvmPackages.llvm # llvm-objdump
       nodejs
@@ -175,7 +175,7 @@ stdenv.mkDerivation ({
       python2
       python3
       rust-cbindgen_pkg
-      rustc
+      rustc_pkg
       which
     ]
     ++ lib.optional gtk3Support wrapGAppsHook
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 6cd9d84a5a1e..64ca912999a4 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -7,10 +7,10 @@ in
 rec {
   firefox = common rec {
     pname = "firefox";
-    ffversion = "78.0.1";
+    ffversion = "79.0";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${ffversion}/source/firefox-${ffversion}.source.tar.xz";
-      sha512 = "mdO6masIpiZBvYi6kpYUTSnsOda04CUs2CL1LNf1Yad+rfY4ga4aFuLtfKqfgV5IcIIl86XeiC+0grd4irbCYg==";
+      sha512 = "0zgf7wdcz992a4dy1rj0ax0k65an7h9p9iihka3jy4jd7w4g2d0x4mxz5iqn2y26hmgnkvjb921zh28biikahgygqja3z2pcx26ic0r";
     };
 
     patches = [
