From: "Ryan Swart" <ryan@talosystems.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tblite: fix python module
Date: Thu, 30 Mar 2023 08:07:34 +0000
Message-ID: <223883.patch.da5ce0a69624@nixpkgs.nixlore.dev>
In-Reply-To: <223883@nixpkgs.nixlore.dev>
References: <223883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223883/commits/da5ce0a6962469d8df7e737f891b58fe7b3e720c
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ge-dep-needed-for-static-compilation.patch | 31 +++++++++++++
 .../science/chemistry/tblite/python.nix       | 46 +++++++++++++++----
 2 files changed, 69 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/libraries/science/chemistry/tblite/0001-fix-multicharge-dep-needed-for-static-compilation.patch

diff --git a/pkgs/development/libraries/science/chemistry/tblite/0001-fix-multicharge-dep-needed-for-static-compilation.patch b/pkgs/development/libraries/science/chemistry/tblite/0001-fix-multicharge-dep-needed-for-static-compilation.patch
new file mode 100644
index 000000000000..d2d84f42e09f
--- /dev/null
+++ b/pkgs/development/libraries/science/chemistry/tblite/0001-fix-multicharge-dep-needed-for-static-compilation.patch
@@ -0,0 +1,31 @@
+From 1885a2349102742e33c5c97a8ab4bcacc032fc70 Mon Sep 17 00:00:00 2001
+From: Ryan Swart <ryan@talosystems.com>
+Date: Thu, 30 Mar 2023 15:50:23 +0800
+Subject: [PATCH] fix: multicharge dep needed for static compilation
+
+---
+ config/meson.build | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/config/meson.build b/config/meson.build
+index 4f76160..629fa5e 100644
+--- a/config/meson.build
++++ b/config/meson.build
+@@ -136,6 +136,14 @@ sdftd3_dep = dependency(
+ )
+ lib_deps += sdftd3_dep
+ 
++# Create multicharge library as subproject
++multicharge_dep = dependency(
++  'multicharge',
++  fallback: ['multicharge'],
++  default_options: ['default_library=static', 'api=false', 'python=false'],
++)
++lib_deps += multicharge_dep
++
+ # Create TOML Fortran as subproject
+ tomlf_dep = dependency(
+   'toml-f',
+-- 
+2.39.2
+
diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
index 00301d957662..f19c3377b178 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/python.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/python.nix
@@ -3,24 +3,54 @@
 , ninja
 , pkg-config
 , tblite
+, numpy
+, simple-dftd3
 , cffi
+, gfortran
+, blas
+, lapack
+, mctc-lib
+, mstore
+, toml-f
+, multicharge
+, dftd4
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   inherit (tblite) pname version src meta;
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
-
-  buildInputs = [ tblite ];
-
-  propagatedBuildInputs = [ cffi ];
+  nativeBuildInputs = [
+    tblite
+    meson
+    ninja
+    pkg-config
+    gfortran
+    mctc-lib
+  ];
+
+  buildInputs = [
+    tblite
+    simple-dftd3
+    blas
+    lapack
+    mctc-lib
+    mstore
+    toml-f
+    multicharge
+    dftd4
+  ];
+
+  propagatedBuildInputs = [ tblite simple-dftd3 cffi numpy ];
+
+  # Add multicharge to the meson deps; otherwise we get missing mod_multicharge errors
+  patches = [ ./0001-fix-multicharge-dep-needed-for-static-compilation.patch ];
 
   format = "other";
-
+  pythonImportsCheck = [ "tblite" "tblite.interface" ];
   configurePhase = ''
     runHook preConfigure
 
-    meson setup build python --prefix=$out
+    meson setup build -Dpython=true --prefix=$out
     cd build
 
     runHook postConfigure
