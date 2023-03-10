From: "MaxHearnden" <maxoscarhearnden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pioneer: 20220203 -> 20230203
Date: Fri, 10 Mar 2023 11:22:26 +0000
Message-ID: <220467.patch.eb632ec3ce76@nixpkgs.nixlore.dev>
In-Reply-To: <220467@nixpkgs.nixlore.dev>
References: <220467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220467/commits/eb632ec3ce76dcaecb81c262325e760771e36d91
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pioneer/5526.patch  | 23 +++++++++++++++++++++++
 pkgs/games/pioneer/default.nix | 12 ++++++++++--
 2 files changed, 33 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/games/pioneer/5526.patch

diff --git a/pkgs/games/pioneer/5526.patch b/pkgs/games/pioneer/5526.patch
new file mode 100644
index 000000000000..b38ad142a5bf
--- /dev/null
+++ b/pkgs/games/pioneer/5526.patch
@@ -0,0 +1,23 @@
+From 058bb753ccddee110ed2fb76908cb25b5a656635 Mon Sep 17 00:00:00 2001
+From: Dmitry Marakasov <amdmi3@amdmi3.ru>
+Date: Fri, 3 Feb 2023 16:26:46 +0300
+Subject: [PATCH] Fix path to lua.h
+
+Fixes build with USE_SYSTEM_LIBLUA. Fixes #5525.
+---
+ src/lua/LuaShip.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/lua/LuaShip.cpp b/src/lua/LuaShip.cpp
+index 1cf96d9cc4..102140a327 100644
+--- a/src/lua/LuaShip.cpp
++++ b/src/lua/LuaShip.cpp
+@@ -19,7 +19,7 @@
+ #include "SpaceStation.h"
+ #include "ship/PlayerShipController.h"
+ #include "ship/PrecalcPath.h"
+-#include "src/lua.h"
++#include "lua.h"
+ 
+ /*
+  * Class: Ship
diff --git a/pkgs/games/pioneer/default.nix b/pkgs/games/pioneer/default.nix
index b70ef8c3dab6..4eb913a87edf 100644
--- a/pkgs/games/pioneer/default.nix
+++ b/pkgs/games/pioneer/default.nix
@@ -7,11 +7,14 @@
 , curl
 , freetype
 #, glew
+, libdeflate
 , libGL
 , libGLU
 , libpng
 , libsigcxx
+, libtiff
 , libvorbis
+, libwebp
 , lua5_2
 , mesa
 , SDL2
@@ -20,15 +23,17 @@
 
 stdenv.mkDerivation rec {
   pname = "pioneer";
-  version = "20220203";
+  version = "20230203";
 
   src = fetchFromGitHub{
     owner = "pioneerspacesim";
     repo = "pioneer";
     rev = version;
-    hash = "sha256-HNVg8Lq6k6gQDmgOdpnBwJ57WSEnn5XwtqzmkDU1WGI=";
+    hash = "sha256-AUz+rcbuxw6RgFbugxhWFCBdHdbYNPgIKsx933STqok=";
   };
 
+  patches = [ ./5526.patch ];
+
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace 'string(TIMESTAMP PROJECT_VERSION "%Y%m%d")' 'set(PROJECT_VERSION ${version})'
@@ -40,11 +45,14 @@ stdenv.mkDerivation rec {
     assimp
     curl
     freetype
+    libdeflate
     libGL
     libGLU
     libpng
     libsigcxx
+    libtiff
     libvorbis
+    libwebp
     lua5_2
     mesa
     SDL2
