From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] qt6.qtbase: fix configureFlags
Date: Sat, 16 Oct 2021 14:45:39 +0000
Message-ID: <141883.patch.91e89b1a86cf@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/91e89b1a86cfa8575d3a27bc7dd7c314b58f2fa8
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qt-6/modules/qtbase.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index d9bb9018e63c..c54a488acc63 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -311,9 +311,18 @@ qtbaseDrv = stdenv.mkDerivation rec {
 
   # TODO Remove obsolete and useless flags once the build will be totally mastered
   configureFlags = [
-    "-plugindir $(out)/$(qtPluginPrefix)"
-    "-qmldir $(out)/$(qtQmlPrefix)"
-    "-docdir $(out)/$(qtDocPrefix)"
+    # TODO verify: `qmake -query QT_INSTALL_HEADERS` should return $dev/include, qmake should find qt headers
+    # TODO try to remove the cmake/qmake patches
+    "-prefix" "$(out)" # required to set other paths https://bugreports.qt.io/browse/QTBUG-33995
+    # TODO test: "-prefix" "/"
+    # plugindir: $(out) or $(bin)?
+    "-plugindir" "$(out)/$(qtPluginPrefix)"
+    "-qmldir" "$(out)/$(qtQmlPrefix)"
+    "-docdir" "$(out)/$(qtDocPrefix)"
+    "-libdir" "$(out)/lib"
+    "-bindir" "$(bin)/bin"
+    "-headerdir" "$(dev)/include"
+    #"-hostdatadir $(dev)" # Data used by qmake. $(dev) or $(out)?
 
     "-verbose"
     "-confirm-license"
