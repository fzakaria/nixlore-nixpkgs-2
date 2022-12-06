From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] qt6.qtbase: detect if file exists
Date: Tue, 06 Dec 2022 02:33:02 +0000
Message-ID: <204724.patch.54452b041dde@nixpkgs.nixlore.dev>
In-Reply-To: <204724@nixpkgs.nixlore.dev>
References: <204724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204724/commits/54452b041dde6ead47ca13616d1e45f0056703db
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index d539abff5130..ae89c223d2df 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -269,7 +269,7 @@ stdenv.mkDerivation rec {
     moveToOutput libexec "$dev"
 
     # fixup .pc file (where to find 'moc' etc.)
-    if [ -d "$dev/lib/pkgconfig" ]; then
+    if [ -f "$dev/lib/pkgconfig/Qt6Core.pc" ]; then
       sed -i "$dev/lib/pkgconfig/Qt6Core.pc" \
         -e "/^bindir=/ c bindir=$dev/bin"
     fi
@@ -277,7 +277,9 @@ stdenv.mkDerivation rec {
     patchShebangs $out $dev
 
     # QTEST_ASSERT and other macros keeps runtime reference to qtbase.dev
-    substituteInPlace "$dev/include/QtTest/qtestassert.h" --replace "__FILE__" "__BASE_FILE__"
+    if [ -f "$dev/include/QtTest/qtestassert.h" ]; then
+      substituteInPlace "$dev/include/QtTest/qtestassert.h" --replace "__FILE__" "__BASE_FILE__"
+    fi
   '';
 
   dontStrip = debugSymbols;
