From: "Aiken Cairncross" <acairncross@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: Factor out version specific attrs
Date: Sat, 20 Feb 2021 16:05:03 +0000
Message-ID: <113796.patch.0ba9e3abae30@nixpkgs.nixlore.dev>
In-Reply-To: <113796@nixpkgs.nixlore.dev>
References: <113796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113796/commits/0ba9e3abae30c5ca706d1e19db0c1297fe90d14d
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/abseil-cpp/20200923.nix         |  4 +++
 .../libraries/abseil-cpp/default.nix          | 27 -----------------
 .../libraries/abseil-cpp/generic.nix          | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 4 files changed, 36 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/libraries/abseil-cpp/20200923.nix
 delete mode 100644 pkgs/development/libraries/abseil-cpp/default.nix
 create mode 100644 pkgs/development/libraries/abseil-cpp/generic.nix

diff --git a/pkgs/development/libraries/abseil-cpp/20200923.nix b/pkgs/development/libraries/abseil-cpp/20200923.nix
new file mode 100644
index 000000000000..fee08ef99fe6
--- /dev/null
+++ b/pkgs/development/libraries/abseil-cpp/20200923.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "20200923.3";
+  sha256 = "1p4djhm1f011ficbjjxx3n8428p8481p20j4glpaawnpsi362hkl";
+}
diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
deleted file mode 100644
index f724c2e0acf1..000000000000
--- a/pkgs/development/libraries/abseil-cpp/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
-
-stdenv.mkDerivation rec {
-  pname = "abseil-cpp";
-  version = "20200923.3";
-
-  src = fetchFromGitHub {
-    owner = "abseil";
-    repo = "abseil-cpp";
-    rev = version;
-    sha256 = "1p4djhm1f011ficbjjxx3n8428p8481p20j4glpaawnpsi362hkl";
-  };
-
-  cmakeFlags = [
-    "-DCMAKE_CXX_STANDARD=17"
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = with lib; {
-    description = "An open-source collection of C++ code designed to augment the C++ standard library";
-    homepage = "https://abseil.io/";
-    license = licenses.asl20;
-    platforms = platforms.all;
-    maintainers = [ maintainers.andersk ];
-  };
-}
diff --git a/pkgs/development/libraries/abseil-cpp/generic.nix b/pkgs/development/libraries/abseil-cpp/generic.nix
new file mode 100644
index 000000000000..044f9fc97b89
--- /dev/null
+++ b/pkgs/development/libraries/abseil-cpp/generic.nix
@@ -0,0 +1,30 @@
+# Version specific attributes
+{ version, sha256 }:
+# Generic attributes
+{ lib, stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "abseil-cpp";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "abseil";
+    repo = "abseil-cpp";
+    rev = version;
+    inherit sha256;
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_CXX_STANDARD=17"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "An open-source collection of C++ code designed to augment the C++ standard library";
+    homepage = "https://abseil.io/";
+    license = licenses.asl20;
+    platforms = platforms.all;
+    maintainers = [ maintainers.andersk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6dd2f6c42ac5..247398ae4d21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13131,7 +13131,8 @@ in
 
   aalib = callPackage ../development/libraries/aalib { };
 
-  abseil-cpp = callPackage ../development/libraries/abseil-cpp { };
+  abseil-cpp_20200923 = callPackage ../development/libraries/abseil-cpp/20200923.nix { };
+  abseil-cpp = abseil-cpp_20200923;
 
   accountsservice = callPackage ../development/libraries/accountsservice { };
 
