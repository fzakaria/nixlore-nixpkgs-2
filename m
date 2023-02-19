From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsmu: init at 1.0.4
Date: Sun, 19 Feb 2023 20:36:11 +0000
Message-ID: <217223.patch.e588d640718b@nixpkgs.nixlore.dev>
In-Reply-To: <217223@nixpkgs.nixlore.dev>
References: <217223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217223/commits/e588d640718be8df8e9970ae1e502d77da3f1eb1
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with optional python module (pysmu)
  disabled because it fails to build due to a change since 1.0.3
---
 pkgs/development/libraries/libsmu/default.nix | 63 +++++++++++++++++++
 .../libraries/libsmu/libsmu-pc.patch          | 14 +++++
 pkgs/top-level/all-packages.nix               |  4 ++
 pkgs/top-level/python-packages.nix            |  5 ++
 4 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/libraries/libsmu/default.nix
 create mode 100644 pkgs/development/libraries/libsmu/libsmu-pc.patch

diff --git a/pkgs/development/libraries/libsmu/default.nix b/pkgs/development/libraries/libsmu/default.nix
new file mode 100644
index 000000000000..8dee81f98e6b
--- /dev/null
+++ b/pkgs/development/libraries/libsmu/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libusb
+, boost
+, doxygen
+, pythonSupport ? false # currently tries to install pip packages in $HOME
+, python
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libsmu";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "analogdevicesinc";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Ko3szo7Oa0k7W/sAj3M7FAifIJR7mG40oy6QF2gzMmQ=";
+  };
+
+  patches = [ ./libsmu-pc.patch ];
+
+  cmakeFlags = [
+    "-DBUILD_CLI=ON"
+    "-DWITH_DOC=ON"
+    "-DBUILD_EXAMPLES=OFF"
+    "-DINSTALL_UDEV_RULES=ON"
+    "-DUDEV_RULES_PATH=${placeholder "out"}/etc/udev/rules.d"
+    "-DBUILD_TESTS=OFF" # tests require access to the ADALM1000 hardware
+    "-DBUILD_PYTHON=${if pythonSupport then "ON" else "OFF"}"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    doxygen
+  ]
+  ++ lib.optionals (pythonSupport) [
+    (python.withPackages ( ps: with ps; [
+      build
+      wheel
+      setuptools
+      cython
+      six
+    ]))
+  ];
+
+  buildInputs = [
+    libusb
+    boost
+  ];
+
+  meta = with lib; {
+    description = "Software abstractions for the ADALM1000 USB SMU";
+    homepage = "https://analogdevicesinc.github.io/libsmu/";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = [ maintainers.evils ];
+  };
+}
diff --git a/pkgs/development/libraries/libsmu/libsmu-pc.patch b/pkgs/development/libraries/libsmu/libsmu-pc.patch
new file mode 100644
index 000000000000..61b6a269c913
--- /dev/null
+++ b/pkgs/development/libraries/libsmu/libsmu-pc.patch
@@ -0,0 +1,14 @@
+diff --git a/dist/libsmu.pc.cmakein b/dist/libsmu.pc.cmakein
+index f89dad9..4ad9b0a 100644
+--- a/dist/libsmu.pc.cmakein
++++ b/dist/libsmu.pc.cmakein
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: libsmu
+ Description: Library for interfacing with M1K devices
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cb79d651bde..fff79317abcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21707,6 +21707,10 @@ with pkgs;
 
   libslirp = callPackage ../development/libraries/libslirp { };
 
+  libsmu = callPackage ../development/libraries/libsmu {
+    python = python3;
+  };
+
   libsndfile = callPackage ../development/libraries/libsndfile {
     inherit (darwin.apple_sdk.frameworks) Carbon AudioToolbox;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f957f38eaede..a9f7c68beabc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9533,6 +9533,11 @@ self: super: with self; {
 
   pyinfra = callPackage ../development/python-modules/pyinfra { };
 
+  pysmu = toPythonModule (pkgs.libsmu.override {
+    pythonSupport = true;
+    inherit python;
+  });
+
   pytibber = callPackage ../development/python-modules/pytibber { };
 
   pytile = callPackage ../development/python-modules/pytile { };
