From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] shiboken6: init at 6.2.0
Date: Sat, 16 Oct 2021 14:44:44 +0000
Message-ID: <141883.patch.e666f5540d55@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/e666f5540d5533f55bb31ff6df23a5d4d605f0ae
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiboken6/default.nix      | 73 +++++++++++++++++++
 .../shiboken6/nix_compile_cflags.patch        | 13 ++++
 pkgs/top-level/python-packages.nix            |  3 +
 3 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/shiboken6/default.nix
 create mode 100644 pkgs/development/python-modules/shiboken6/nix_compile_cflags.patch

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
new file mode 100644
index 000000000000..2f1a0890f23c
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -0,0 +1,73 @@
+{
+  python,
+  fetchurl,
+  lib,
+  pyside6,
+  cmake,
+  qt6,
+  llvmPackages_13,
+}: let
+  llvmPackages = llvmPackages_13;
+  stdenv = llvmPackages.stdenv;
+in
+  stdenv.mkDerivation rec {
+    pname = "shiboken6";
+
+    inherit (pyside6) version src;
+
+    patches = [
+      ./nix_compile_cflags.patch
+    ];
+
+    preBuild = ''
+      cd sources/${pname}
+    '';
+
+    CLANG_INSTALL_DIR = llvmPackages.libclang.lib;
+
+    nativeBuildInputs = [cmake python];
+
+    buildInputs =
+      (with python.pkgs; [
+        packaging
+        setuptools
+        wheel
+        # sphinx # uncomment to build docs
+      ])
+      ++ [
+        python
+        llvmPackages.libclang
+        llvmPackages.libllvm
+        qt6.qtbase
+      ];
+
+    cmakeFlags = [
+      "-DBUILD_TESTS=OFF"
+      "-DNUMPY_INCLUDE_DIR=${python.pkgs.numpy}/${python.sitePackages}/numpy/core/include"
+    ];
+
+    #QT_LOGGING_RULES = "*.debug=true"; # debug
+
+    dontWrapQtApps = true;
+
+    postInstall = ''
+      rm $out/bin/shiboken_tool.py
+      cd ../../..
+      python setup.py egg_info --build-type=shiboken6
+      cp -r shiboken6.egg-info $out/${python.sitePackages}/
+    '';
+
+    # CMake Error at /nix/store/hci18lwgg9lfdh5fz1rhkf24jdkrky06-shiboken6-6.2.2-dev/lib/cmake/Shiboken6-6.2.2/Shiboken6Targets.cmake:82 (message):
+    #   The imported target "Shiboken6::libshiboken" references the file
+    #      "/nix/store/hci18lwgg9lfdh5fz1rhkf24jdkrky06-shiboken6-6.2.2-dev/lib/libshiboken6.cpython-39-x86_64-linux-gnu.so.6.2.2"
+    #   but this file does not exist.  Possible reasons include:
+    #outputs = [ "out" "dev"];
+
+    meta = with lib; {
+      description = "Generator for the pyside6 Qt bindings";
+      license = with licenses; [gpl2 lgpl21];
+      homepage = "https://wiki.qt.io/Qt_for_Python";
+      maintainers = with maintainers; [];
+      broken = stdenv.isDarwin;
+    };
+  }
diff --git a/pkgs/development/python-modules/shiboken6/nix_compile_cflags.patch b/pkgs/development/python-modules/shiboken6/nix_compile_cflags.patch
new file mode 100644
index 000000000000..3f21bd451e4d
--- /dev/null
+++ b/pkgs/development/python-modules/shiboken6/nix_compile_cflags.patch
@@ -0,0 +1,13 @@
+--- a/sources/shiboken6/ApiExtractor/clangparser/compilersupport.cpp
++++ b/sources/shiboken6/ApiExtractor/clangparser/compilersupport.cpp
+@@ -172,6 +172,10 @@
+                     headerPath.type = HeaderType::FrameworkSystem;
+                     headerPath.path.truncate(headerPath.path.size() - frameworkPath().size());
+                 }
++                // detect qt paths https://bugreports.qt.io/browse/PYSIDE-1802
++                else if (headerPath.path.startsWith("/nix/store/") && headerPath.path.indexOf("-qt") == 43) {
++                    headerPath.type = HeaderType::Standard;
++                }
+                 result.append(headerPath);
+             }
+         } else if (line.startsWith(QByteArrayLiteral("#include <...> search starts here"))) {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ba7835d415e..c3f0064f2b6f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9141,9 +9141,12 @@ in {
   shellingham = callPackage ../development/python-modules/shellingham { };
 
   shiboken2 = toPythonModule (callPackage ../development/python-modules/shiboken2 {
+    # TODO(milahu) remove next line?
     inherit (pkgs) cmake llvmPackages qt5;
   });
 
+  shiboken6 = toPythonModule (callPackage ../development/python-modules/shiboken6 { });
+
   shippai = callPackage ../development/python-modules/shippai { };
 
   shodan = callPackage ../development/python-modules/shodan { };
