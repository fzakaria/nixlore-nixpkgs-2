From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] dill: init at 2.4.1
Date: Sat, 07 May 2022 09:39:00 +0000
Message-ID: <171934.patch.4baa28e54e29@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/4baa28e54e29a407fbb2e7084fbe0da6d671f32a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dill/default.nix | 46 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/libraries/dill/default.nix

diff --git a/pkgs/development/libraries/dill/default.nix b/pkgs/development/libraries/dill/default.nix
new file mode 100644
index 000000000000..6cc4e43fc17e
--- /dev/null
+++ b/pkgs/development/libraries/dill/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, perl
+, libffi
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dill";
+  version = "2.4.1";
+
+  src = fetchFromGitHub {
+    owner = "GTkorvo";
+    repo = "dill";
+    rev = "v${version}";
+    sha256 = "NiRVHAQzGDVs5Mc6kwDpbJQJoSs90qohFF5UR8huFRs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    perl
+  ];
+
+  propagatedBuildInputs = [
+    libffi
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
+    description = "Instruction-level code generation, register allocation and simple optimizations for generating executable code directly into memory regions";
+    homepage = "https://github.com/GTkorvo/dill";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ce09726e64a..81731751a5f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16968,6 +16968,8 @@ with pkgs;
 
   dclib = callPackage ../development/libraries/dclib { };
 
+  dill = callPackage ../development/libraries/dill { };
+
   dillo = callPackage ../applications/networking/browsers/dillo {
     fltk = fltk13;
   };
