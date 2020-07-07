From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/47] deepin.dde-polkit-agent: 5.0.0 -> 5.2.0.7
Date: Tue, 07 Jul 2020 19:36:06 +0000
Message-ID: <92625.patch.fd7ddb0d3a20@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/fd7ddb0d3a20600f5101929bfb6cff5637d0f8e4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/dde-polkit-agent/default.nix       | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-polkit-agent/default.nix b/pkgs/desktops/deepin/dde-polkit-agent/default.nix
index 1ca9a80abaf1..27ef225d3afe 100644
--- a/pkgs/desktops/deepin/dde-polkit-agent/default.nix
+++ b/pkgs/desktops/deepin/dde-polkit-agent/default.nix
@@ -1,29 +1,31 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , qmake
-, qttools
-, polkit-qt
-, dtkcore
-, dtkwidget
 , dde-qt-dbus-factory
+, dtkwidget
+, gsettings-qt
+, polkit-qt
+, qtmultimedia
+, qttools
+, qtx11extras
 , deepin
 }:
 
 mkDerivation rec {
   pname = "dde-polkit-agent";
-  version = "5.0.0";
+  version = "5.2.0.7";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "00p8syx6rfwhq7wdsk37hm9mvwd0kwj9h0s39hii892h1psd84q9";
+    sha256 = "076laqrnwr87dp459xl5ji51hisv1g3j4gsvx8bd31048rx3nfbn";
   };
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     qmake
     qttools
     deepin.setupHook
@@ -31,15 +33,20 @@ mkDerivation rec {
 
   buildInputs = [
     dde-qt-dbus-factory
-    dtkcore
     dtkwidget
+    gsettings-qt
     polkit-qt
+    qtmultimedia
+    qtx11extras
   ];
 
   postPatch = ''
     searchHardCodedPaths
     patchShebangs translate_generation.sh
 
+    # https://github.com/linuxdeepin/developer-center/issues/1721
+    substituteInPlace policykitlistener.cpp --replace 'bool is_deepin = true' 'bool is_deepin = false'
+
     fixPath $out /usr dde-polkit-agent.pro polkit-dde-authentication-agent-1.desktop
     fixPath /run/current-system/sw /usr/lib/polkit-1-dde/plugins pluginmanager.cpp
   '';
