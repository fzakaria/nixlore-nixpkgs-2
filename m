From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] seacas-exodus: init at 2022-01-27
Date: Sat, 07 May 2022 09:38:55 +0000
Message-ID: <171934.patch.9d4a0598b8b4@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/9d4a0598b8b4e830cfdc889d5eb777915d07010c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/seacas-exodus/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/libraries/seacas-exodus/default.nix

diff --git a/pkgs/development/libraries/seacas-exodus/default.nix b/pkgs/development/libraries/seacas-exodus/default.nix
new file mode 100644
index 000000000000..b42d85bab9cd
--- /dev/null
+++ b/pkgs/development/libraries/seacas-exodus/default.nix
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
+  pname = "exodus";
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7430b7ab4c74..19ecdca6dc15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20499,6 +20499,8 @@ with pkgs;
 
   sblim-sfcc = callPackage ../development/libraries/sblim-sfcc {};
 
+  seacas-exodus = callPackage ../development/libraries/seacas-exodus { };
+
   selinux-sandbox = callPackage ../os-specific/linux/selinux-sandbox { };
 
   seasocks = callPackage ../development/libraries/seasocks { };
