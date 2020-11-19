From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] firefox: use rust-cbindgen_0_15 for version >= 83
Date: Thu, 19 Nov 2020 10:17:35 +0000
Message-ID: <104260.patch.4d7ba2423051@nixpkgs.nixlore.dev>
In-Reply-To: <104260@nixpkgs.nixlore.dev>
References: <104260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104260/commits/4d7ba2423051892d7a0cfa1097ed3cd623648948
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 01cdafe395cc..931b0e351b09 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -10,7 +10,7 @@
 , libvpx_1_8
 , icu67, libpng, jemalloc, glib
 , autoconf213, which, gnused, cargo, rustc, llvmPackages
-, rust-cbindgen, nodejs, nasm, fetchpatch
+, rust-cbindgen, rust-cbindgen_0_15, nodejs, nasm, fetchpatch
 , gnum4
 , debugBuild ? false
 
@@ -94,6 +94,7 @@ let
             else "/bin";
 
   nss_pkg = if lib.versionAtLeast ffversion "82" then nss_latest else nss_3_53;
+  rust-cbindgen_pkg = if lib.versionAtLeast ffversion "83" then rust-cbindgen_0_15 else rust-cbindgen;
 in
 
 stdenv.mkDerivation ({
@@ -207,7 +208,7 @@ stdenv.mkDerivation ({
       pkgconfig
       python2
       python3
-      rust-cbindgen
+      rust-cbindgen_pkg
       rustc
       which
     ]
