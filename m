From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/47] deepin.dde-network-utils: 5.0.1 -> 6.1.0101.1
Date: Tue, 07 Jul 2020 19:35:55 +0000
Message-ID: <92625.patch.afe7a9e53f15@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/afe7a9e53f1598bc74c76f7422ec554175881def
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-network-utils/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-network-utils/default.nix b/pkgs/desktops/deepin/dde-network-utils/default.nix
index d54558acf080..3d35f47682d3 100644
--- a/pkgs/desktops/deepin/dde-network-utils/default.nix
+++ b/pkgs/desktops/deepin/dde-network-utils/default.nix
@@ -3,9 +3,10 @@
 , fetchFromGitHub
 , substituteAll
 , qmake
-, pkgconfig
+, pkg-config
 , qttools
 , dde-qt-dbus-factory
+, gsettings-qt
 , proxychains
 , which
 , deepin
@@ -13,24 +14,25 @@
 
 mkDerivation rec {
   pname = "dde-network-utils";
-  version = "5.0.1";
+  version = "6.1.0101.1";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "0670kfnkplf7skkd1ql6y9x15kmrcbdv1005qwkg4vn8hic6s0z3";
+    sha256 = "11vllzq0v8nns6lzi44b4318m5jwcgahhv7hfap56zjiibqyzfwm";
   };
 
   nativeBuildInputs = [
     qmake
-    pkgconfig
+    pkg-config
     qttools
     deepin.setupHook
   ];
 
   buildInputs = [
     dde-qt-dbus-factory
+    gsettings-qt
     proxychains
     which
   ];
