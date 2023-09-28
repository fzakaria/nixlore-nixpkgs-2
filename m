From: "the-furry-hubofeverything" <53921912+the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] blender: Added blender-addons repo
Date: Thu, 28 Sep 2023 06:57:03 +0000
Message-ID: <257780.patch.a9ecc71347b0@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780/commits/a9ecc71347b0af623bd4a5b0a4dbf2af36e43de4
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes patching issue. Blender-addons-contrib is not included, as decided upstream.
---
 pkgs/applications/misc/blender/default.nix    | 21 ++++++++++++---
 pkgs/applications/misc/blender/draco-p1.patch | 13 ++++++++++
 pkgs/applications/misc/blender/draco-p2.patch | 12 +++++++++
 pkgs/applications/misc/blender/draco.patch    | 26 -------------------
 4 files changed, 43 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/applications/misc/blender/draco-p1.patch
 create mode 100644 pkgs/applications/misc/blender/draco-p2.patch
 delete mode 100644 pkgs/applications/misc/blender/draco.patch

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index deb5dbe0f9e2..15409571a56c 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -24,6 +24,7 @@
 let
   pythonPackages = python310Packages;
   inherit (pythonPackages) python;
+  blenderVersion = "4.0.2";
   buildEnv = callPackage ./wrapper.nix {};
   optix = fetchzip {
     # url taken from the archlinux blender PKGBUILD
@@ -34,22 +35,36 @@ let
     # Blender uses private APIs, need to patch to expose them
     patches = (old.patches or [ ]) ++ [ ./libdecor.patch ];
   });
+  blender-addons = fetchFromGitea {
+    domain = "projects.blender.org";
+    owner = "blender";
+    repo = "blender-addons";
+    rev = "v${blenderVersion}";
+    hash = "sha256-tJhI4d8drU0uRb4HLarRuihQ9FNs35e+ewclcuqB8jo=";
+
+    postFetch = "patch -p3 -d $out < ${./draco-p2.patch}";
+  };
 
 in
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "blender";
-  version = "4.0.2";
+  version = "${blenderVersion}";
 
   src = fetchFromGitea {
     domain = "projects.blender.org";
     owner = "blender";
     repo = "blender";
-    rev = "v${version}";
+    rev = "v${blenderVersion}";
     hash = "sha256-DLSiXfi+4F3a+mb96T9SWvM0dld5DQvQpHhFgePuwuQ=";
   };
 
+  prePatch = ''
+    mkdir scripts/addons
+    cp -Rv ${blender-addons}/* scripts/addons
+  '';
+
   patches = [
-    ./draco.patch
+    ./draco-p1.patch
   ] ++ lib.optional stdenv.isDarwin ./darwin.patch;
 
   nativeBuildInputs =
diff --git a/pkgs/applications/misc/blender/draco-p1.patch b/pkgs/applications/misc/blender/draco-p1.patch
new file mode 100644
index 000000000000..d4f03586a912
--- /dev/null
+++ b/pkgs/applications/misc/blender/draco-p1.patch
@@ -0,0 +1,13 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -898,11 +898,6 @@ set_and_warn_dependency(WITH_PYTHON WITH_CYCLES        OFF)
+ set_and_warn_dependency(WITH_PYTHON WITH_DRACO         OFF)
+ set_and_warn_dependency(WITH_PYTHON WITH_MOD_FLUID     OFF)
+ 
+-if(WITH_DRACO AND NOT WITH_PYTHON_INSTALL)
+-  message(STATUS "WITH_DRACO requires WITH_PYTHON_INSTALL to be ON, disabling WITH_DRACO for now")
+-  set(WITH_DRACO OFF)
+-endif()
+-
+ # enable boost for cycles, audaspace or i18n
+ # otherwise if the user disabled
diff --git a/pkgs/applications/misc/blender/draco-p2.patch b/pkgs/applications/misc/blender/draco-p2.patch
new file mode 100644
index 000000000000..1fa8910ff1f6
--- /dev/null
+++ b/pkgs/applications/misc/blender/draco-p2.patch
@@ -0,0 +1,12 @@
+--- a/scripts/addons/io_scene_gltf2/io/com/gltf2_io_draco_compression_extension.py
++++ b/scripts/addons/io_scene_gltf2/io/com/gltf2_io_draco_compression_extension.py
+@@ -17,7 +17,7 @@ def dll_path() -> Path:
+     """
+     lib_name = 'extern_draco'
+-    blender_root = Path(bpy.app.binary_path).parent
++    blender_root = Path(bpy.app.binary_path).parent.parent
+-    python_lib = Path('{v[0]}.{v[1]}/python/lib'.format(v=bpy.app.version))
++    python_lib = Path('share/blender/{v[0]}.{v[1]}/python-ext/lib'.format(v=bpy.app.version))
+     python_version = 'python{v[0]}.{v[1]}'.format(v=sys.version_info)
+ 
+     path = os.environ.get('BLENDER_EXTERN_DRACO_LIBRARY_PATH')
diff --git a/pkgs/applications/misc/blender/draco.patch b/pkgs/applications/misc/blender/draco.patch
deleted file mode 100644
index 2a856a0638ae..000000000000
--- a/pkgs/applications/misc/blender/draco.patch
+++ /dev/null
@@ -1,26 +0,0 @@
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -898,11 +898,6 @@ set_and_warn_dependency(WITH_PYTHON WITH_CYCLES        OFF)
- set_and_warn_dependency(WITH_PYTHON WITH_DRACO         OFF)
- set_and_warn_dependency(WITH_PYTHON WITH_MOD_FLUID     OFF)
- 
--if(WITH_DRACO AND NOT WITH_PYTHON_INSTALL)
--  message(STATUS "WITH_DRACO requires WITH_PYTHON_INSTALL to be ON, disabling WITH_DRACO for now")
--  set(WITH_DRACO OFF)
--endif()
--
- # enable boost for cycles, audaspace or i18n
- # otherwise if the user disabled
- 
---- a/scripts/addons/io_scene_gltf2/io/com/gltf2_io_draco_compression_extension.py
-+++ b/scripts/addons/io_scene_gltf2/io/com/gltf2_io_draco_compression_extension.py
-@@ -17,7 +17,7 @@ def dll_path() -> Path:
-     """
-     lib_name = 'extern_draco'
--    blender_root = Path(bpy.app.binary_path).parent
-+    blender_root = Path(bpy.app.binary_path).parent.parent
--    python_lib = Path('{v[0]}.{v[1]}/python/lib'.format(v=bpy.app.version))
-+    python_lib = Path('share/blender/{v[0]}.{v[1]}/python-ext/lib'.format(v=bpy.app.version))
-     python_version = 'python{v[0]}.{v[1]}'.format(v=sys.version_info)
- 
-     path = os.environ.get('BLENDER_EXTERN_DRACO_LIBRARY_PATH')
