From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] ffs: init at 1.6.0
Date: Sat, 07 May 2022 09:39:01 +0000
Message-ID: <171934.patch.05d6d7a4eac1@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/05d6d7a4eac154de1b9c990c986048364efb46b2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffs/default.nix | 50 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/libraries/ffs/default.nix

diff --git a/pkgs/development/libraries/ffs/default.nix b/pkgs/development/libraries/ffs/default.nix
new file mode 100644
index 000000000000..3f59e9b00f56
--- /dev/null
+++ b/pkgs/development/libraries/ffs/default.nix
@@ -0,0 +1,50 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, bison
+, flex
+, perl
+, atl
+, dill
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ffs";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "GTkorvo";
+    repo = "ffs";
+    rev = "v${version}";
+    sha256 = "WTrlqzpBmIHEstWXnhKopKT2UWOkdzGF/7lpB1foPVo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    bison
+    flex
+    perl
+  ];
+
+  buildInputs = [
+    atl
+    dill
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+
+    # Does not handle absolute paths
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  meta = with lib; {
+    description = "Middleware library for highly efficient binary data communication";
+    homepage = "https://github.com/GTkorvo/ffs";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81731751a5f3..bca12cf347f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17107,6 +17107,8 @@ with pkgs;
 
   fflas-ffpack = callPackage ../development/libraries/fflas-ffpack { };
 
+  ffs = callPackage ../development/libraries/ffs { };
+
   forge = callPackage ../development/libraries/forge {
     cudatoolkit = buildPackages.cudatoolkit_11;
   };
