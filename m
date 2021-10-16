From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] qt-6: fix: Qt5Core.pc: No such file
Date: Sat, 16 Oct 2021 14:44:41 +0000
Message-ID: <141883.patch.4c98d69a9cf3@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/4c98d69a9cf37e4d35fdccb96083e7ff21b58b0b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index fcf46411e1c1..a91c88731299 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -332,10 +332,6 @@ stdenv.mkDerivation {
     # Move development tools to $dev
     moveQtDevTools
     moveToOutput bin "$dev"
-
-    # fixup .pc file (where to find 'moc' etc.)
-    sed -i "$dev/lib/pkgconfig/Qt5Core.pc" \
-      -e "/^host_bins=/ c host_bins=$dev/bin"
   '';
 
   dontStrip = debugSymbols;
