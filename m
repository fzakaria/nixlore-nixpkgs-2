From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] squash! seacas-exodus: init at 2022-01-27
Date: Sat, 07 May 2022 09:38:58 +0000
Message-ID: <171934.patch.22f7aafa4377@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/22f7aafa43776c903783e2e337249919ec1d013c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exodusII: init at 2022-01-27
---
 .../libraries/exodusII/default.nix            | 47 +++++++++++++++++++
 .../libraries/seacas-exodus/default.nix       | 47 -------------------
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 49 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/development/libraries/exodusII/default.nix
 delete mode 100644 pkgs/development/libraries/seacas-exodus/default.nix

diff --git a/pkgs/development/libraries/exodusII/default.nix b/pkgs/development/libraries/exodusII/default.nix
new file mode 100644
index 000000000000..63aaaeb55d36
--- /dev/null
+++ b/pkgs/development/libraries/exodusII/default.nix
@@ -0,0 +1,47 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, netcdf
+, hdf5
+}:
+
+let
+  fortranSupport = false;
+in
+stdenv.mkDerivation rec {
+  pname = "exodusII";
+  version = "2022-01-27";
+
+  src = fetchFromGitHub {
+    owner = "gsjaardema";
+    repo = "seacas";
+    rev = "v${version}";
+    sha256 = "mHTRUK+48icF9EzUUO6TPZEHqq/gAhKmqqXOXQ4s6Jo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    netcdf
+    hdf5
+  ];
+
+  cmakeFlags = [
+    "-DSEACASProj_ENABLE_SEACASExodus:BOOL=ON"
+    "-DSEACASExodus_ENABLE_STATIC:BOOL=OFF"
+    "-DSEACASProj_ENABLE_SEACASExodus_for:BOOL=${lib.boolToString fortranSupport}"
+    "-DSEACASProj_ENABLE_SEACASExoIIv2for32:BOOL=${lib.boolToString fortranSupport}"
+    "-DSEACASProj_ENABLE_Fortran:BOOL=${lib.boolToString fortranSupport}"
+  ];
+
+  meta = with lib; {
+    description = "Finite Element Data Model";
+    homepage = "https://github.com/gsjaardema/seacas";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/development/libraries/seacas-exodus/default.nix b/pkgs/development/libraries/seacas-exodus/default.nix
deleted file mode 100644
index b42d85bab9cd..000000000000
--- a/pkgs/development/libraries/seacas-exodus/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-, netcdf
-, hdf5
-}:
-
-let
-  fortranSupport = false;
-in
-stdenv.mkDerivation rec {
-  pname = "exodus";
-  version = "2022-01-27";
-
-  src = fetchFromGitHub {
-    owner = "gsjaardema";
-    repo = "seacas";
-    rev = "v${version}";
-    sha256 = "mHTRUK+48icF9EzUUO6TPZEHqq/gAhKmqqXOXQ4s6Jo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    netcdf
-    hdf5
-  ];
-
-  cmakeFlags = [
-    "-DSEACASProj_ENABLE_SEACASExodus:BOOL=ON"
-    "-DSEACASExodus_ENABLE_STATIC:BOOL=OFF"
-    "-DSEACASProj_ENABLE_SEACASExodus_for:BOOL=${lib.boolToString fortranSupport}"
-    "-DSEACASProj_ENABLE_SEACASExoIIv2for32:BOOL=${lib.boolToString fortranSupport}"
-    "-DSEACASProj_ENABLE_Fortran:BOOL=${lib.boolToString fortranSupport}"
-  ];
-
-  meta = with lib; {
-    description = "Finite Element Data Model";
-    homepage = "https://github.com/gsjaardema/seacas";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ jtojnar ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2b483140d4b..8ce09726e64a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17066,6 +17066,8 @@ with pkgs;
 
   exiv2 = callPackage ../development/libraries/exiv2 { };
 
+  exodusII = callPackage ../development/libraries/exodusII { };
+
   expat = callPackage ../development/libraries/expat { };
 
   exprtk = callPackage ../development/libraries/exprtk { };
@@ -20501,8 +20503,6 @@ with pkgs;
 
   sblim-sfcc = callPackage ../development/libraries/sblim-sfcc {};
 
-  seacas-exodus = callPackage ../development/libraries/seacas-exodus { };
-
   selinux-sandbox = callPackage ../os-specific/linux/selinux-sandbox { };
 
   seasocks = callPackage ../development/libraries/seasocks { };
