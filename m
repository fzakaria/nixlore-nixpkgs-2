From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsmu: 1.0.3 -> 1.0.4; without pysmu
Date: Fri, 01 Oct 2021 18:26:54 +0000
Message-ID: <140185.patch.095e30be0f11@nixpkgs.nixlore.dev>
In-Reply-To: <140185@nixpkgs.nixlore.dev>
References: <140185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140185/commits/095e30be0f117fd4291ada5faed36fdcafec60f3
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsmu/default.nix | 33 ++++++++++++++-----
 .../libraries/libsmu/libsmu-pc.patch          | 14 ++++++++
 pkgs/top-level/all-packages.nix               |  4 ++-
 3 files changed, 41 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/libraries/libsmu/libsmu-pc.patch

diff --git a/pkgs/development/libraries/libsmu/default.nix b/pkgs/development/libraries/libsmu/default.nix
index 4f4e4978a0b5..809a46e81525 100644
--- a/pkgs/development/libraries/libsmu/default.nix
+++ b/pkgs/development/libraries/libsmu/default.nix
@@ -6,36 +6,51 @@
 , libusb
 , boost
 , doxygen
-, pythonSupport ? false
+, gtest
+, pythonSupport ? false # currently tries to install pip packages in $HOME
 , python
 }:
 
 stdenv.mkDerivation rec {
   pname = "libsmu";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "analogdevicesinc";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "0m3bfrs1ipv2mvfhvfsmaw30xl5f7pdw70pd5ahj3lgiyfss74z3";
+    rev = "dbb484f004d9eb5251aa4667f5cf09b3ff5610e2"; # v1.0.4 but not ambiguous with the branch by that name
+    hash = "sha256-Ko3szo7Oa0k7W/sAj3M7FAifIJR7mG40oy6QF2gzMmQ=";
   };
 
-  patchPhase = ''
-    substituteInPlace CMakeLists.txt --replace "/etc/udev/rules.d" "${placeholder "out"}/etc/udev/rules.d"
-  '';
+  patches = [ ./libsmu-pc.patch ];
+
+  cmakeFlags = [
+    "-DBUILD_CLI=ON"
+    "-DWITH_DOC=ON"
+    "-DBUILD_EXAMPLES=OFF"
+    "-DINSTALL_UDEV_RULES=ON"
+    "-DUDEV_RULES_PATH=${placeholder "out"}/etc/udev/rules.d"
+    "-DBUILD_TESTS=ON"
+  ]
+  ++ (if (pythonSupport) then [
+    "-DBUILD_PYTHON=ON"
+  ]
+  else [
+    "-DBUILD_PYTHON=OFF"
+  ]);
 
   nativeBuildInputs = with python.pkgs; [
     cmake
     pkgconfig
     doxygen
+    gtest
   ]
   ++ lib.optionals (pythonSupport) [
     python
     cython
     python.pkgs.setuptools
-  ]
-  ;
+    build
+  ];
 
   buildInputs = [
     libusb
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
index 9004fc995427..a5d6b8ae5714 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20650,7 +20650,9 @@ with pkgs;
 
   libslirp = callPackage ../development/libraries/libslirp { };
 
-  libsmu = callPackage ../development/libraries/libsmu { };
+  libsmu = callPackage ../development/libraries/libsmu {
+    python = python3;
+  };
 
   libsndfile = callPackage ../development/libraries/libsndfile {
     inherit (darwin.apple_sdk.frameworks) Carbon AudioToolbox;
