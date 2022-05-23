From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] freetype: patch for multiple CVEs
Date: Mon, 23 May 2022 05:51:26 +0000
Message-ID: <174077.patch.c5ee24a8949b@nixpkgs.nixlore.dev>
In-Reply-To: <174077@nixpkgs.nixlore.dev>
References: <174077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174077/commits/c5ee24a8949bfa23eccfbb938f735f4d97e988f8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:

- CVE-2022-27404
- CVE-2022-27405
- CVE-2022-27406
---
 pkgs/development/libraries/freetype/default.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 6c66561f29f2..79f21f3f7d35 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl
+{ lib, stdenv, fetchurl, fetchpatch
 , buildPackages, pkgsHostHost
 , pkg-config, which, makeWrapper
 , zlib, bzip2, libpng, gnumake, glib
@@ -27,6 +27,21 @@ stdenv.mkDerivation rec {
     ++ lib.optional (!stdenv.isLinux) gnumake;
 
   patches = [
+    (fetchpatch {
+      name = "CVE-2022-27404.patch";
+      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/53dfdcd8198d2b3201a23c4bad9190519ba918db.patch";
+      sha256 = "185yj99i38iwzfl8yg1bkv2xc3ij0vwdh0wc592jl4jj1251n7yi";
+    })
+    (fetchpatch {
+      name = "CVE-2022-27405.patch";
+      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/22a0cccb4d9d002f33c1ba7a4b36812c7d4f46b5.patch";
+      sha256 = "1lxkhk55r3pr8ixh0a39ip95296ln5xfavg071z6g8sshjw2l8wn";
+    })
+    (fetchpatch {
+      name = "CVE-2022-27406.patch";
+      url = "https://gitlab.freedesktop.org/freetype/freetype/-/commit/0c2bdb01a2e1d24a3e592377a6d0822856e10df2.patch";
+      sha256 = "18l10xmyrwjaiygnl15d2l130va9g8xw37wazc3wc8j004akq2rv";
+    })
     ./enable-table-validation.patch
   ] ++ lib.optional useEncumberedCode ./enable-subpixel-rendering.patch;
 
