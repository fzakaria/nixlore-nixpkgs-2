From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendungeons: unbreak
Date: Wed, 18 Nov 2020 16:32:15 +0000
Message-ID: <104184.patch.3fe30101d21a@nixpkgs.nixlore.dev>
In-Reply-To: <104184@nixpkgs.nixlore.dev>
References: <104184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104184/commits/3fe30101d21aa1162b19aababae47ef7532f8ffd
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/opendungeons/cmakepaths.patch | 6 +++---
 pkgs/games/opendungeons/default.nix      | 6 ++++++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/opendungeons/cmakepaths.patch b/pkgs/games/opendungeons/cmakepaths.patch
index bcffd7a22bcf..5e8918cb5a22 100644
--- a/pkgs/games/opendungeons/cmakepaths.patch
+++ b/pkgs/games/opendungeons/cmakepaths.patch
@@ -1,6 +1,6 @@
---- ../CMakeLists.txt	
-+++ ../CMakeLists.txt	
-@@ -31,12 +31,12 @@
+--- a/CMakeLists.txt	
++++ b/CMakeLists.txt	
+@@ -30,12 +30,12 @@
      set(OD_PLUGINS_CFG_PATH ".")
  else()
      # Set binary and data install locations if we want to use the installer
diff --git a/pkgs/games/opendungeons/default.nix b/pkgs/games/opendungeons/default.nix
index 64b6c07f4a2a..9d9fabfe1737 100644
--- a/pkgs/games/opendungeons/default.nix
+++ b/pkgs/games/opendungeons/default.nix
@@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
 
   patches = [ ./cmakepaths.patch ];
 
+  postPatch = ''
+    sed -i "s|<OIS/|<ois/|" \
+      source/modes/AbstractApplicationMode.h \
+      source/modes/InputManager.cpp
+  '';
+
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ cmake ogre cegui boost sfml openal ois ];
   NIX_LDFLAGS = "-lpthread";
