From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] ioss: init at 2022-01-27
Date: Sat, 07 May 2022 09:39:07 +0000
Message-ID: <171934.patch.e00ae103db23@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/e00ae103db2339c29bbb3a2e327a07ef66adc36d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ioss/default.nix | 49 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/libraries/ioss/default.nix

diff --git a/pkgs/development/libraries/ioss/default.nix b/pkgs/development/libraries/ioss/default.nix
new file mode 100644
index 000000000000..8577c437d1eb
--- /dev/null
+++ b/pkgs/development/libraries/ioss/default.nix
@@ -0,0 +1,49 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, netcdf
+, exodusII
+, zoltan
+}:
+
+let
+  fortranSupport = false;
+in
+stdenv.mkDerivation rec {
+  pname = "ioss";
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
+    exodusII
+    zoltan
+  ];
+
+  cmakeFlags = [
+    "-DSEACASProj_ENABLE_SEACASIoss:BOOL=ON"
+    "-DSEACASProj_ENABLE_SEACASExodus:BOOL=OFF"
+    "-DSEACASProj_ENABLE_Zoltan:BOOL=OFF"
+    "-DBUILD_SHARED_LIBS:BOOL=ON"
+    "-DSEACASProj_ENABLE_Fortran:BOOL=${lib.boolToString fortranSupport}"
+  ];
+
+  meta = with lib; {
+    description = "Sierra IO System";
+    homepage = "https://github.com/gsjaardema/seacas";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34e957d2f716..4f674fde4b4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17989,6 +17989,8 @@ with pkgs;
 
   ios-cross-compile = callPackage ../development/compilers/ios-cross-compile/9.2.nix {};
 
+  ioss = callPackage ../development/libraries/ioss { };
+
   ip2location-c = callPackage ../development/libraries/ip2location-c { };
 
   irrlicht = if !stdenv.isDarwin then
