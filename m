From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] qt6.qtbase: patch $dev/mkspecs/features/qt_config.prf
Date: Sat, 16 Oct 2021 14:45:40 +0000
Message-ID: <141883.patch.a1032a3dcd42@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/a1032a3dcd42af796b5b38c097da5e45fa991e51
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO rebase: maybe this is fixed in ad2e36de8 fix configureFlags
---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index c54a488acc63..99f566b7dd0a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -1042,6 +1042,9 @@ else (qtbaseDrv // stdenv.mkDerivation rec {
     echo "verify that all _IMPORT_PREFIX are replaced done"
     )
 
+    # .* = $$[QT_HOST_DATA/get] -> $dev
+    sed -i -E 's,^(QMAKE_QT_CONFIG) = .*/(mkspecs/qconfig.pri)$,\1 = '$dev'/\2,' $dev/mkspecs/features/qt_config.prf
+
     echo "cached build: qtbaseDrv = ${qtbaseDrv}"
 
     echo "out = $out"
