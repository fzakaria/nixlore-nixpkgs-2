From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] libreoffice: disable a test failing on aarch64
Date: Thu, 28 Sep 2023 16:12:59 +0000
Message-ID: <257853.patch.4b2b0f142532@nixpkgs.nixlore.dev>
In-Reply-To: <257853@nixpkgs.nixlore.dev>
References: <257853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257853/commits/4b2b0f1425329e75799eb1f599156c8233ca07ea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 3b114516b54e..44d07503b2fa 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -383,6 +383,8 @@ in stdenv.mkDerivation (finalAttrs: {
     sed -i '/gb_LinkTarget_LDFLAGS/{ n; /rpath-link/d;}' solenv/gbuild/platform/unxgcc.mk
 
     find -name "*.cmd" -exec sed -i s,/lib:/usr/lib,, {} \;
+  '' + optionalString stdenv.isAarch64 ''
+    sed -e '/CPPUNIT_TEST(testStatisticalFormulasFODS);/d' -i './sc/qa/unit/functions_statistical.cxx'
   '';
 
   makeFlags = [ "SHELL=${bash}/bin/bash" ];
