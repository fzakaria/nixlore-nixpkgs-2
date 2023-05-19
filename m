From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clblast: init at 1.5.3
Date: Fri, 19 May 2023 21:04:54 +0000
Message-ID: <232897.patch.fec45da9ca3a@nixpkgs.nixlore.dev>
In-Reply-To: <232897@nixpkgs.nixlore.dev>
References: <232897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232897/commits/fec45da9ca3a1a077a13d18dcb743f03f8c443ad
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clblast/0001-fix-pkg-config-paths.patch   | 14 +++++++
 .../science/math/clblast/default.nix          | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/clblast/0001-fix-pkg-config-paths.patch
 create mode 100644 pkgs/development/libraries/science/math/clblast/default.nix

diff --git a/pkgs/development/libraries/science/math/clblast/0001-fix-pkg-config-paths.patch b/pkgs/development/libraries/science/math/clblast/0001-fix-pkg-config-paths.patch
new file mode 100644
index 000000000000..e903eb853c9b
--- /dev/null
+++ b/pkgs/development/libraries/science/math/clblast/0001-fix-pkg-config-paths.patch
@@ -0,0 +1,14 @@
+diff --git a/clblast.pc.in b/clblast.pc.in
+index c66210f1..9b4385f5 100644
+--- a/clblast.pc.in
++++ b/clblast.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
++includedir=@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_LIBDIR@
+ 
+ Name: CLBlast
+ Description: CLBlast is a modern, lightweight, performant and tunable OpenCL BLAS library written in C++11
diff --git a/pkgs/development/libraries/science/math/clblast/default.nix b/pkgs/development/libraries/science/math/clblast/default.nix
new file mode 100644
index 000000000000..cffbdf74acdd
--- /dev/null
+++ b/pkgs/development/libraries/science/math/clblast/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, opencl-headers
+, ocl-icd
+, OpenCL
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clblast";
+  version = "1.5.3";
+
+  src = fetchFromGitHub {
+    owner = "CNugteren";
+    repo = "CLBlast";
+    rev = version;
+    hash = "sha256-1FNt+lVt8AMkkEtkP61ND2ZmsMJ3ZuU2m2yIUt51mSg=";
+  };
+
+  patches = [ ./0001-fix-pkg-config-paths.patch ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    opencl-headers
+    ocl-icd
+  ] ++ lib.optionals stdenv.isDarwin [
+    OpenCL
+  ];
+
+  meta = with lib; {
+    homepage = "https://cnugteren.github.io/clblast";
+    changelog = "https://github.com/CNugteren/CLBlast/blob/${version}/CHANGELOG";
+    description = "The tuned OpenCL BLAS library";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ joachimschmidt557 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68bed0c68649..9231970f384d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37691,6 +37691,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Accelerate CoreGraphics CoreVideo OpenCL;
   };
 
+  clblast = callPackage ../development/libraries/science/math/clblast {
+    inherit (darwin.apple_sdk.frameworks) OpenCL;
+  };
+
   cliquer = callPackage ../development/libraries/science/math/cliquer { };
 
   coin-utils = callPackage ../development/libraries/science/math/coin-utils { };
