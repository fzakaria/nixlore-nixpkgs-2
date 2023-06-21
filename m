From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.dde-device-formatter: unstable-2022-09-05 -> 0.0.1.15
Date: Wed, 21 Jun 2023 07:16:10 +0000
Message-ID: <238903.patch.6571dd991284@nixpkgs.nixlore.dev>
In-Reply-To: <238903@nixpkgs.nixlore.dev>
References: <238903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238903/commits/6571dd991284694f5b29e07f64c040b58404128e
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/dde-device-formatter/default.nix    | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/deepin/tools/dde-device-formatter/default.nix b/pkgs/desktops/deepin/tools/dde-device-formatter/default.nix
index 66137f4d50f2..7bc12672472d 100644
--- a/pkgs/desktops/deepin/tools/dde-device-formatter/default.nix
+++ b/pkgs/desktops/deepin/tools/dde-device-formatter/default.nix
@@ -1,7 +1,6 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, fetchpatch
 , dtkwidget
 , deepin-gettext-tools
 , qt5integration
@@ -16,25 +15,20 @@
 
 stdenv.mkDerivation rec {
   pname = "dde-device-formatter";
-  version = "unstable-2022-09-05";
+  version = "0.0.1.15";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
-    rev = "9b8489cb2bb7c85bd62557d16a5eabc94100512e";
-    sha256 = "sha256-Mi48dSDCoKhr8CGt9z64/9d7+r9QSrPPICv+R5VDuaU=";
+    rev = version;
+    hash = "sha256-M0XKvo/Qph09GIlqXTdYyPWilWyQhvFAF3c9Yf1Z9m0=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "chore-do-not-use-hardcode-path.patch";
-      url = "https://github.com/linuxdeepin/dde-device-formatter/commit/b836a498b8e783e0dff3820302957f15ee8416eb.patch";
-      sha256 = "sha256-i/VqJ6EmCyhE6weHKUB66bW6b51gLyssIAzb5li4aJM=";
-    })
-  ];
-
   postPatch = ''
-    substituteInPlace dde-device-formatter.pro --replace "/usr" "$out"
+    substituteInPlace translate_desktop2ts.sh translate_ts2desktop.sh \
+      --replace "/usr/bin/deepin-desktop-ts-convert" "deepin-desktop-ts-convert"
+    substituteInPlace dde-device-formatter.pro dde-device-formatter.desktop \
+      --replace "/usr" "$out"
     patchShebangs *.sh
   '';
 
