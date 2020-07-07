From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/47] deepin.deepin-calculator: 5.0.1 -> 5.5.28
Date: Tue, 07 Jul 2020 19:36:22 +0000
Message-ID: <92625.patch.e81cf6a842c3@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/e81cf6a842c39d7e6189042759ca73ae2a2e3509
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-calculator/default.nix      | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-calculator/default.nix b/pkgs/desktops/deepin/deepin-calculator/default.nix
index 67ead7d314aa..912bfd25b6a5 100644
--- a/pkgs/desktops/deepin/deepin-calculator/default.nix
+++ b/pkgs/desktops/deepin/deepin-calculator/default.nix
@@ -1,44 +1,40 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
-, qmake
-, qttools
-, qtsvg
-, dtkcore
+, pkg-config
+, cmake
 , dtkwidget
+, qttools
 , deepin
 }:
 
 mkDerivation rec {
   pname = "deepin-calculator";
-  version = "5.0.1";
+  version = "5.5.28";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0f26y7b3giybybhvlzbnwcw8kidzvhq66h0c15n9ww81gnlqf7v5";
+    sha256 = "00ld72rrfijhiqzhvhy2lyn7x2hmlmpdf7kksxajy2c7kzv3h0jp";
   };
 
   nativeBuildInputs = [
-    qmake
-    pkgconfig
+    cmake
+    pkg-config
     qttools
     deepin.setupHook
   ];
 
   buildInputs = [
-    dtkcore
     dtkwidget
-    qtsvg
   ];
 
   postPatch = ''
     searchHardCodedPaths  # debugging
     patchShebangs translate_generation.sh
-    fixPath $out /usr deepin-calculator.pro
-    substituteInPlace deepin-calculator.desktop --replace "Exec=deepin-calculator" "Exec=$out/bin/deepin-calculator"
+    fixPath $out /usr CMakeLists.txt
+    substituteInPlace deepin-calculator.desktop --replace Exec=deepin-calculator Exec=$out/bin/deepin-calculator
   '';
 
   postFixup = ''
