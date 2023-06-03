From: "Timothy Gallion" <timbama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osqp: fix cmake config install path for headers The current version of osqp does appends the install prefix twice which does not allow for downstream packages to use cmake.
Date: Sat, 03 Jun 2023 22:14:58 +0000
Message-ID: <235850.patch.308908c48352@nixpkgs.nixlore.dev>
In-Reply-To: <235850@nixpkgs.nixlore.dev>
References: <235850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235850/commits/308908c4835286630862e9e88950a47f3ab5ae86
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/osqp/default.nix   |  6 +++++
 .../math/osqp/fix-cmake-header-path.diff      | 22 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/osqp/fix-cmake-header-path.diff

diff --git a/pkgs/development/libraries/science/math/osqp/default.nix b/pkgs/development/libraries/science/math/osqp/default.nix
index bf22e1d74d93..e53bb5968b81 100644
--- a/pkgs/development/libraries/science/math/osqp/default.nix
+++ b/pkgs/development/libraries/science/math/osqp/default.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  patches = [
+    # Fix header path including prefix twice.
+    # https://github.com/osqp/osqp/pull/481
+    ./fix-cmake-header-path.diff
+  ];
+
   meta = with lib; {
     description = "A quadratic programming solver using operator splitting";
     homepage = "https://osqp.org";
diff --git a/pkgs/development/libraries/science/math/osqp/fix-cmake-header-path.diff b/pkgs/development/libraries/science/math/osqp/fix-cmake-header-path.diff
new file mode 100644
index 000000000000..fd9c87a46f4e
--- /dev/null
+++ b/pkgs/development/libraries/science/math/osqp/fix-cmake-header-path.diff
@@ -0,0 +1,22 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index afd7bb94..cdae69b1 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -282,7 +282,7 @@ target_include_directories(osqpstatic PRIVATE ${linsys_solvers_includes})
+ # Declare include directories for the cmake exported target
+ target_include_directories(osqpstatic
+                            PUBLIC "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
+-                                  "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}/osqp>")
++                                  "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/osqp>")
+ 
+ # Install Static Library
+ # ----------------------------------------------
+@@ -321,7 +321,7 @@ if (NOT PYTHON AND NOT MATLAB AND NOT R_LANG AND NOT EMBEDDED)
+     # Declare include directories for the cmake exported target
+     target_include_directories(osqp
+                                PUBLIC "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
+-                                      "$<INSTALL_INTERFACE:$<INSTALL_PREFIX>/${CMAKE_INSTALL_INCLUDEDIR}/osqp>")
++                                      "$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/osqp>")
+ 
+     # Install osqp shared library
+     install(TARGETS osqp
