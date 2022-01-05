From: "moben" <moben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: fix build
Date: Wed, 05 Jan 2022 08:38:15 +0000
Message-ID: <153520.c1005484224@nixpkgs.nixlore.dev>
In-Reply-To: <153520@nixpkgs.nixlore.dev>
References: <153520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153520#issuecomment-1005484224
X-GitHub-Login: moben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the change suggested by @bobby285271 locally, which fixed the build.

Specifically:

```

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 8572ff15c1d..decb63ed880 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, lib, pam, python3, libxslt, perl, ArchiveZip, box2d, gettext
+{ stdenv, fetchurl, fetchpatch, lib, pam, python3, libxslt, perl, ArchiveZip, box2d, gettext
 , IOCompress, zlib, libjpeg, expat, freetype, libwpd
 , libxml2, db, curl, fontconfig, libsndfile, neon
 , bison, flex, zip, unzip, gtk3, libmspack, getopt, file, cairo, which
diff --git a/pkgs/applications/office/libreoffice/src-fresh/override.nix b/pkgs/applications/office/libreoffice/src-fresh/override.nix
index 1e0ee64bd1f..2ca887f8ebc 100644
--- a/pkgs/applications/office/libreoffice/src-fresh/override.nix
+++ b/pkgs/applications/office/libreoffice/src-fresh/override.nix
@@ -1,4 +1,4 @@
-{ lib, kdeIntegration, ... }:
+{ lib, kdeIntegration, fetchpatch, ... }:
 attrs:
 {
   postConfigure = attrs.postConfigure + ''
@@ -8,4 +8,18 @@ attrs:
     (lib.enableFeature kdeIntegration "kf5")
     "--without-system-zxing"
   ];
+  patches = attrs.patches or [ ] ++ [
+    # CppunitTest_sc_subsequent_filters_test2: fix test depending on current year
+    # https://gerrit.libreoffice.org/c/core/+/127361
+    (fetchpatch {
+      url = "https://github.com/LibreOffice/core/commit/4f448763825f4e906d221d9e1059ea344d7a1ad1.patch";
+      sha256 = "sha256-3fgxcgGDMp/zbZ+0nAlZC+skZZmBbU7O74G5aPV67M0=";
+    })
+    # CppunitTest_sc_subsequent_filters_test2: check format instead of string
+    # https://gerrit.libreoffice.org/c/core/+/127887
+    (fetchpatch {
+      url = "https://github.com/LibreOffice/core/commit/d5f36648643399ad63006a97a1f58b81690ccddf.patch";
+      sha256 = "sha256-IOvY92jYxF8kH3IrNL5FlUSLAF04XOBglVhsF8I+/EU=";
+    })
+  ];
 }
 ```
