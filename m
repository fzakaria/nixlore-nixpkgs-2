From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice-qt: fix build
Date: Wed, 11 May 2022 15:05:35 +0000
Message-ID: <172577.patch.6195d9fb6f8a@nixpkgs.nixlore.dev>
In-Reply-To: <172577@nixpkgs.nixlore.dev>
References: <172577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172577/commits/6195d9fb6f8a3075e929ccd5fa7e80833faa7cc1
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix          | 3 ---
 .../office/libreoffice/src-fresh/override.nix             | 7 ++++++-
 .../office/libreoffice/src-still/override.nix             | 8 +++++++-
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index c1744389e98f..7b2ccecc16cc 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -121,13 +121,10 @@ in (mkDrv rec {
       'GPGMEPP_CFLAGS=-I${gpgme.dev}/include/gpgme++'
   '' + lib.optionalString kdeIntegration ''
       substituteInPlace configure.ac \
-        --replace kcoreaddons_version.h KCoreAddons/kcoreaddons_version.h \
         --replace '$QT5INC'             ${qtbase.dev}/include \
         --replace '$QT5LIB'             ${qtbase.out}/lib \
         --replace '-I$qt5_incdir '      '-I${qtx11extras.dev}/include '\
         --replace '-L$qt5_libdir '      '${libs [ qtbase qtx11extras ]} ' \
-        --replace '$KF5INC'             ${kcoreaddons.dev}/include \
-        --replace '$KF5LIB'             ${kcoreaddons.out}/lib \
         --replace '$kf5_incdir/KCore'   ${inc kcoreaddons "KCore"} \
         --replace '$kf5_incdir/KI18n'   ${inc ki18n "KI18n"} \
         --replace '$kf5_incdir/KConfig' ${inc kconfig "KConfig"} \
diff --git a/pkgs/applications/office/libreoffice/src-fresh/override.nix b/pkgs/applications/office/libreoffice/src-fresh/override.nix
index ace442176dd9..98693fb710a3 100644
--- a/pkgs/applications/office/libreoffice/src-fresh/override.nix
+++ b/pkgs/applications/office/libreoffice/src-fresh/override.nix
@@ -1,6 +1,11 @@
-{ lib, kdeIntegration, ... }:
+{ lib, kdeIntegration, kio ? null, ... }:
 attrs:
 {
+  postPatch = attrs.postPatch + lib.optionalString kdeIntegration ''
+    substituteInPlace configure.ac \
+      --replace '$KF5INC' ${kio.dev}/include \
+      --replace '$KF5LIB' ${kio.out}/lib
+  '';
   postConfigure = attrs.postConfigure + ''
     sed -e '/CPPUNIT_TEST(Import_Export_Import);/d' -i './sw/qa/inc/swmodeltestbase.hxx'
     sed -e '/CPPUNIT_ASSERT(!bRTL);/d' -i './vcl/qa/cppunit/text.cxx'
diff --git a/pkgs/applications/office/libreoffice/src-still/override.nix b/pkgs/applications/office/libreoffice/src-still/override.nix
index 75fb085b9c91..4745d96a1a6c 100644
--- a/pkgs/applications/office/libreoffice/src-still/override.nix
+++ b/pkgs/applications/office/libreoffice/src-still/override.nix
@@ -1,6 +1,12 @@
-{ lib, kdeIntegration, commonsLogging, ... }:
+{ lib, kdeIntegration, commonsLogging, kcoreaddons ? null, ... }:
 attrs:
 {
+  postPatch = attrs.postPatch + lib.optionalString kdeIntegration ''
+    substituteInPlace configure.ac \
+      --replace kcoreaddons_version.h KCoreAddons/kcoreaddons_version.h \
+      --replace '$KF5INC'             ${kcoreaddons.dev}/include \
+      --replace '$KF5LIB'             ${kcoreaddons.out}/lib
+  '';
   postConfigure = attrs.postConfigure + ''
     sed -e '/CPPUNIT_TEST(Import_Export_Import);/d' -i './sw/qa/inc/swmodeltestbase.hxx'
     sed -e '/CPPUNIT_ASSERT_EQUAL(11148L, pOleObj->GetLogicRect().getWidth());/d ' -i sc/qa/unit/subsequent_filters-test.cxx
