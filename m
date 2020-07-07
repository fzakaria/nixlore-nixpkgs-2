From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/47] deepin.dde-qt-dbus-factory: 5.0.1 -> 5.3.0.4
Date: Tue, 07 Jul 2020 19:36:19 +0000
Message-ID: <92625.patch.2449acd1fee6@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/2449acd1fee6ccb405be668eb24bb587e89ec7df
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix b/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
index c7efb0f4b044..c7badeecba14 100644
--- a/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
+++ b/pkgs/desktops/deepin/dde-qt-dbus-factory/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dde-qt-dbus-factory";
-  version = "5.0.1";
+  version = "5.3.0.4";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    sha256 = "1wbh4jgvy3c09ivy0vvfk0azkg4d2sv37y23c9rq49jb3sakcjgm";
+    sha256 = "0x45d44i08nvqps299c1hw36qv849g7nks52ggwmk3hg01p7iav2";
   };
 
   nativeBuildInputs = [
@@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
     deepin.setupHook
   ];
 
+  qmakeFlags = [
+    "QMAKE_PKGCONFIG_PREFIX=${placeholder "out"}"
+  ];
+
   postPatch = ''
     searchHardCodedPaths
     fixPath $out /usr \
@@ -29,7 +33,9 @@ stdenv.mkDerivation rec {
       libdframeworkdbus/libdframeworkdbus.pro
   '';
 
-  enableParallelBuilding = true;
+  postFixup = ''
+    searchHardCodedPaths $out
+  '';
 
   passthru.updateScript = deepin.updateScript { inherit pname version src; };
 
