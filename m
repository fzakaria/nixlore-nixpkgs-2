From: "Sridhar Ratnakumar" <srid@srid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] luabind: Fix compilation on darwin
Date: Thu, 06 Apr 2023 15:14:16 +0000
Message-ID: <225009.patch.96c2e70e7d61@nixpkgs.nixlore.dev>
In-Reply-To: <225009@nixpkgs.nixlore.dev>
References: <225009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225009/commits/96c2e70e7d61a4ec079e07c85b6467300cc246f7
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/luabind/0.9.1_darwin_dylib.patch      | 13 +++++++++++++
 pkgs/development/libraries/luabind/default.nix      | 10 +++++-----
 2 files changed, 18 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/luabind/0.9.1_darwin_dylib.patch

diff --git a/pkgs/development/libraries/luabind/0.9.1_darwin_dylib.patch b/pkgs/development/libraries/luabind/0.9.1_darwin_dylib.patch
new file mode 100644
index 000000000000..b6a8b0f290d3
--- /dev/null
+++ b/pkgs/development/libraries/luabind/0.9.1_darwin_dylib.patch
@@ -0,0 +1,13 @@
+diff --git a/Jamroot b/Jamroot
+index 83dfcbb..cc4eb62 100755
+--- a/Jamroot
++++ b/Jamroot
+@@ -84,7 +84,7 @@ else if [ os.name ] in LINUX MACOSX FREEBSD
+     local lib = $(prefix)/lib ;
+ 
+     local names = liblua5.1 liblua51 liblua libluajit-5.1 ;
+-    local extensions = .a .so ;
++    local extensions = .a .so .dylib ;
+ 
+     library = [ GLOB $(lib)/lua51 $(lib)/lua5.1 $(lib)/lua $(lib) :
+         $(names)$(extensions) ] ;
diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
index b36e6f34c826..b6b1ef9e6a12 100644
--- a/pkgs/development/libraries/luabind/default.nix
+++ b/pkgs/development/libraries/luabind/default.nix
@@ -5,13 +5,13 @@ stdenv.mkDerivation rec {
   version = "0.9.1";
 
   src = fetchFromGitHub {
-    owner = "luabind";
+    owner = "juspay";
     repo = "luabind";
-    rev = "v${version}";
-    sha256 = "sha256-sK1ca2Oj9yXdmxyXeDO3k8YZ1g+HxIXLhvdTWdPDdag=";
+    rev = "darwin";
+    sha256 = "sha256-U2kJ/aMszto9hmcDDhabqaB63WmLpjMn5AEJ31j+RbI=";
   };
 
-  patches = [ ./0.9.1_modern_boost_fix.patch ./0.9.1_boost_1.57_fix.patch ./0.9.1_discover_luajit.patch ];
+  # patches = [ ./0.9.1_modern_boost_fix.patch ./0.9.1_boost_1.57_fix.patch ./0.9.1_discover_luajit.patch ./0.9.1_darwin_dylib.patch ];
 
   buildInputs = [ boost-build lua boost ];
 
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/luabind/luabind";
     description = "A library that helps you create bindings between C++ and Lua";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
