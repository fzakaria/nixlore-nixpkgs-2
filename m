From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] qt6.qtwayland: fix deps
Date: Sat, 16 Oct 2021 14:45:37 +0000
Message-ID: <141883.patch.96bbc7b65c6a@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/96bbc7b65c6a972d826adeef1fa83f0744fb79b8
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtwayland.nix      | 30 +++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 48f8c4d54946..ce0831217370 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,18 +1,38 @@
+/*
+FIXME
+The following OPTIONAL packages have not been found:
+ * Qt6Quick
+-> qtdeclarative?
+*/
+
 { qtModule
 , qtbase
-
 , libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
 # TODO should be inherited from qtbase
-
+, qtquick3d
+, qtdeclarative
 , wayland
 , pkg-config
-, xlibs
+, xlibsWrapper
+, libdrm
 }:
 
 qtModule {
   pname = "qtwayland";
-  qtInputs = [ qtbase ];
-  buildInputs = [ wayland pkg-config xlibs.libxcb xlibs.libxcb.dev
+  qtInputs = [
+    qtbase
+    #qtdeclarative # qtquick not here?
+  ];
+  buildInputs = [ wayland pkg-config xlibsWrapper libdrm
     libglvnd libxkbcommon vulkan-headers libX11 libXcomposite ];
   outputs = [ "out" "dev" "bin" ];
+/*
+  # FIXME qtdeclarative cmake files?
+  # add LINK_DIRECTORIES to
+  # /nix/store/ifp0qbw57pxqsddpmpvnw2wgyxhcbmsq-qtdeclarative-6.2.1-dev/lib/cmake/Qt6Quick/Qt6QuickTargets.cmake
+  # set_target_properties(Qt6::Quick PROPERTIES
+  preConfigure = ''
+    export LD_LIBRARY_PATH="${qtdeclarative}/lib:$LD_LIBRARY_PATH"
+  '';
+*/
 }
