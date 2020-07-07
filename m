From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/47] deepin.deepin-shortcut-viewer: 5.0.0 -> 5.0.2
Date: Tue, 07 Jul 2020 19:35:52 +0000
Message-ID: <92625.patch.5dedfdd129c2@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/5dedfdd129c294ff63d98810bc55599515a2efa4
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-shortcut-viewer/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-shortcut-viewer/default.nix b/pkgs/desktops/deepin/deepin-shortcut-viewer/default.nix
index 76d8847b73fc..b83623bae4f1 100644
--- a/pkgs/desktops/deepin/deepin-shortcut-viewer/default.nix
+++ b/pkgs/desktops/deepin/deepin-shortcut-viewer/default.nix
@@ -1,9 +1,10 @@
 { stdenv
 , mkDerivation
 , fetchFromGitHub
-, pkgconfig
+, pkg-config
 , qmake
 , dtkcore
+, dtkgui
 , dtkwidget
 , qt5integration
 , deepin
@@ -11,27 +12,35 @@
 
 mkDerivation rec {
   pname = "deepin-shortcut-viewer";
-  version = "5.0.0";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "13vz8kjdqkrhgpvdgrvwn62vwzbyqp88hjm5m4rcqg3bh56709ma";
+    sha256 = "0wgfbpf90xgl78q526gdn6cpnrkkr6a2d0axgabnijs608i9wfpc";
   };
 
   nativeBuildInputs = [
-    pkgconfig
+    pkg-config
     qmake
+    deepin.setupHook
   ];
 
   buildInputs = [
     dtkcore
+    dtkgui
     dtkwidget
     qt5integration
   ];
 
-  enableParallelBuilding = true;
+  postPatch = ''
+    searchHardCodedPaths # debugging
+  '' ;
+
+  postFixup = ''
+    searchHardCodedPaths $out # debugging
+  '' ;
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
