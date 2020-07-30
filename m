From: "Luke Gorrie" <luke@snabb.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] blender: Add spacenavSupport option, enabled by default
Date: Thu, 30 Jul 2020 13:27:18 +0000
Message-ID: <94234.patch.6e3ddd25b5c5@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234/commits/6e3ddd25b5c5ca242a177a1903e2e602342a71a7
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds Blender with support for 3D input devices such as 3Dconexxsion
Spacemouse.

Patched Blender to recognize the device-ID of the wireless Spacemouse
that I bought in 2020. Has to be upstreamed to Blender separately.

Enabled by default even though the feature is obscure because enabling
has low impact (small dependency) while enabling manually has larger
impact (have to compile Blender which takes a long time.)
---
 .../blender/3dconnexion-spacemouse-wireless.patch   | 13 +++++++++++++
 pkgs/applications/misc/blender/default.nix          |  7 +++++--
 2 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/misc/blender/3dconnexion-spacemouse-wireless.patch

diff --git a/pkgs/applications/misc/blender/3dconnexion-spacemouse-wireless.patch b/pkgs/applications/misc/blender/3dconnexion-spacemouse-wireless.patch
new file mode 100644
index 000000000000..f0575333b658
--- /dev/null
+++ b/pkgs/applications/misc/blender/3dconnexion-spacemouse-wireless.patch
@@ -0,0 +1,13 @@
+diff --git a/intern/ghost/intern/GHOST_NDOFManager.cpp b/intern/ghost/intern/GHOST_NDOFManager.cpp
+index dda78c0ac5b..be1c4c95185 100644
+--- a/intern/ghost/intern/GHOST_NDOFManager.cpp
++++ b/intern/ghost/intern/GHOST_NDOFManager.cpp
+@@ -239,7 +239,7 @@ bool GHOST_NDOFManager::setDevice(unsigned short vendor_id, unsigned short produ
+     case 0x256F:  // 3Dconnexion
+       switch (product_id) {
+         case 0xC62E:  // plugged in
+-        case 0xC62F:  // wireless
++        case 0xC62F: case 0xC652: // wireless
+           puts("ndof: using SpaceMouse Wireless");
+           m_deviceType = NDOF_SpaceMouseWireless;
+           m_buttonCount = 2;
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 232ab1b2df02..e617df6ce22e 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -7,6 +7,7 @@
 , jackaudioSupport ? false, libjack2
 , cudaSupport ? config.cudaSupport or false, cudatoolkit
 , colladaSupport ? true, opencollada
+, spacenavSupport ? true, libspnav
 , makeWrapper
 , pugixml, SDL, Cocoa, CoreGraphics, ForceFeedback, OpenAL, OpenGL
 }:
@@ -24,7 +25,8 @@ stdenv.mkDerivation rec {
     sha256 = "1kd74nzqvpcpsb4lghnjj9z3ps93lzqbhkv3lp5p79rqs8y64i23";
   };
 
-  patches = lib.optional stdenv.isDarwin ./darwin.patch;
+  patches = [ (lib.optional stdenv.isDarwin ./darwin.patch)
+              (lib.optional spacenavSupport ./3dconnexion-spacemouse-wireless.patch) ];
 
   nativeBuildInputs = [ cmake ] ++ optional cudaSupport addOpenGLRunpath;
   buildInputs =
@@ -48,7 +50,8 @@ stdenv.mkDerivation rec {
     ])
     ++ optional jackaudioSupport libjack2
     ++ optional cudaSupport cudatoolkit
-    ++ optional colladaSupport opencollada;
+    ++ optional colladaSupport opencollada
+    ++ optional spacenavSupport libspnav;
 
   postPatch =
     if stdenv.isDarwin then ''
