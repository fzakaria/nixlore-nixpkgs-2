From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fcron: modernizing
Date: Sun, 13 Dec 2026 11:35:13 +0000
Message-ID: <601807.patch.506a0919992a@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/506a0919992affc92900f361d571a02e8009c5bc
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213113513.egbuedXKAh3MN5TkbFqGj3zltD8DCBHDCogXe43OphA@z>

---
 pkgs/by-name/fc/fcron/package.nix | 47 +++++++++++++++++++++++++++----
 1 file changed, 41 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fc/fcron/package.nix b/pkgs/by-name/fc/fcron/package.nix
index 6e5919366711..3ead35c232e7 100644
--- a/pkgs/by-name/fc/fcron/package.nix
+++ b/pkgs/by-name/fc/fcron/package.nix
@@ -4,13 +4,19 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   fetchpatch2,
   autoreconfHook,
   perl,
   buildPackages,
   busybox,
   vim,
+  docbook2x,
+  docbook_sgml_dtd_41,
+  dsssl,
+  lynx,
+  openjade,
+  python3,
   sendmailProgram ?
     if lib.meta.availableOn stdenv.hostPlatform busybox then "${busybox}/sbin/sendmail" else null,
   editorProgram ? if lib.meta.availableOn stdenv.hostPlatform vim then "${vim}/bin/vi" else null,
@@ -19,16 +25,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcron";
-  version = "3.4.1";
+  version = "3_4_1";
 
-  src = fetchurl {
-    url = "http://fcron.free.fr/archives/fcron-${finalAttrs.version}.src.tar.gz";
-    sha256 = "sha256-dXF+ORbLzvvN5Y57/VFRUNdfdjI4Wy22vdL7wkKJ7NU=";
+  src = fetchFromGitHub {
+    owner = "yo8192";
+    repo = "fcron";
+    tag = "ver${finalAttrs.version}";
+    sha256 = "sha256-OvYD9Cb1Kzt/rBZpO0Ahu7nmtRJHPH2gfYZSXZ6EFMY=";
   };
 
   # fcron-test-for-fdatasync.patch below modifies configure.in and config.h.in,
   # so configure needs to be rebuilt.
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook2x
+    dsssl
+    lynx
+    openjade
+    python3
+  ];
 
   buildInputs = [ perl ];
 
@@ -56,11 +71,30 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-rootname=root"
     "--with-rootgroup=root"
     "--disable-checks"
+    "--with-db2man=${docbook2x}/bin/docbook2man"
+    "--with-dsssl-dir=${dsssl}/share/sgml/docbook/dsssl-stylesheets"
   ]
   ++ lib.optionals (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [
     "ac_cv_func_memcmp_working=yes"
   ];
 
+  # The GitHub source does not include prebuilt documentation.
+  postPatch = ''
+    substituteInPlace doc/Makefile.in \
+      --replace-fail 'install-staged: doc-if-none clean' 'install-staged: doc-if-none' \
+      --replace-fail '> /dev/null 2>&1 ;' ';'
+  '';
+
+  env.SGML_CATALOG_FILES = lib.concatStringsSep ":" [
+    "${openjade}/share/sgml/openjade/catalog"
+    "${docbook_sgml_dtd_41}/sgml/dtd/docbook-4.1/docbook.cat"
+  ];
+
+  # docbook2x's docbook2man expects SGML input.
+  preBuild = ''
+    makeFlagsArray+=("DB2MAN_BEFORE=docbook2man --sgml" "DB2MAN_AFTER=")
+  '';
+
   installTargets = [ "install-staged" ]; # install does also try to change permissions of /etc/* files
 
   # fcron tries to install pid into system directory on install
@@ -93,5 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://fcron.free.fr";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ guelakais ];
   };
 })
