From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] zoltan: init at 2022-01-27
Date: Sat, 07 May 2022 09:39:06 +0000
Message-ID: <171934.patch.06b4fc96d82c@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/06b4fc96d82c2890446fa1ffd2f62beeae7294dc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/zoltan/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/libraries/zoltan/default.nix

diff --git a/pkgs/development/libraries/zoltan/default.nix b/pkgs/development/libraries/zoltan/default.nix
new file mode 100644
index 000000000000..8d67bd76b4fc
--- /dev/null
+++ b/pkgs/development/libraries/zoltan/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+}:
+
+let
+  fortranSupport = false;
+in
+stdenv.mkDerivation rec {
+  pname = "Zoltan";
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
+    # TODO: Package pympi separately?
+  ];
+
+  cmakeFlags = [
+    "-DSEACASProj_ENABLE_Zoltan:BOOL=ON"
+    "-DBUILD_SHARED_LIBS:BOOL=ON"
+    "-DSEACASProj_ENABLE_Fortran:BOOL=${lib.boolToString fortranSupport}"
+  ];
+
+  meta = with lib; {
+    description = "Toolkit for Load-balancing, Partitioning, Ordering and Coloring";
+    homepage = "https://github.com/gsjaardema/seacas";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d159b9e077d..34e957d2f716 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21288,6 +21288,8 @@ with pkgs;
 
   zita-resampler = callPackage ../development/libraries/audio/zita-resampler { };
 
+  zoltan = callPackage ../development/libraries/zoltan { };
+
   zz = callPackage ../development/compilers/zz { };
 
   zziplib = callPackage ../development/libraries/zziplib { };
