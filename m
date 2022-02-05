From: "Yevhen Shymotiuk" <yshym@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: provide multiple versions
Date: Sat, 05 Feb 2022 14:24:06 +0000
Message-ID: <158248.patch.0dd467c19adf@nixpkgs.nixlore.dev>
In-Reply-To: <158248@nixpkgs.nixlore.dev>
References: <158248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158248/commits/0dd467c19adfd0ad35b7f0c30ed3b8d765441886
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/abseil-cpp/20210324.nix         | 12 +++++
 .../libraries/abseil-cpp/default.nix          | 47 ++-----------------
 .../libraries/abseil-cpp/generic.nix          | 41 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 +++-
 4 files changed, 62 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/development/libraries/abseil-cpp/20210324.nix
 create mode 100644 pkgs/development/libraries/abseil-cpp/generic.nix

diff --git a/pkgs/development/libraries/abseil-cpp/20210324.nix b/pkgs/development/libraries/abseil-cpp/20210324.nix
new file mode 100644
index 000000000000..d583c37dfa01
--- /dev/null
+++ b/pkgs/development/libraries/abseil-cpp/20210324.nix
@@ -0,0 +1,12 @@
+import ./generic.nix {
+  version = "20210324.2";
+  sha256 = "sha256-fcxPhuI2eL/fnd6nT11p8DpUNwGNaXZmd03yOiZcOT0=";
+  patches = fetchpatch: [
+    # Use CMAKE_INSTALL_FULL_{LIBDIR,INCLUDEDIR}
+    # https://github.com/abseil/abseil-cpp/pull/963
+    (fetchpatch {
+      url = "https://github.com/abseil/abseil-cpp/commit/5bfa70c75e621c5d5ec095c8c4c0c050dcb2957e.patch";
+      sha256 = "0nhjxqfxpi2pkfinnqvd5m4npf9l1kg39mjx9l3087ajhadaywl5";
+    })
+  ];
+}
diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
index 2ade512de310..0e450846dc46 100644
--- a/pkgs/development/libraries/abseil-cpp/default.nix
+++ b/pkgs/development/libraries/abseil-cpp/default.nix
@@ -1,45 +1,4 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, cmake
-, static ? stdenv.hostPlatform.isStatic
-, cxxStandard ? null
-}:
-
-stdenv.mkDerivation rec {
-  pname = "abseil-cpp";
-  version = "20210324.2";
-
-  src = fetchFromGitHub {
-    owner = "abseil";
-    repo = "abseil-cpp";
-    rev = version;
-    sha256 = "0g9rbhk3mwjdfxk7cscd04vm8fphd5flz9yykpgvyy1nwa34zk3x";
-  };
-
-  patches = [
-    # Use CMAKE_INSTALL_FULL_{LIBDIR,INCLUDEDIR}
-    # https://github.com/abseil/abseil-cpp/pull/963
-    (fetchpatch {
-      url = "https://github.com/abseil/abseil-cpp/commit/5bfa70c75e621c5d5ec095c8c4c0c050dcb2957e.patch";
-      sha256 = "0nhjxqfxpi2pkfinnqvd5m4npf9l1kg39mjx9l3087ajhadaywl5";
-    })
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
-  ] ++ lib.optionals (cxxStandard != null) [
-    "-DCMAKE_CXX_STANDARD=${cxxStandard}"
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
+import ./generic.nix {
+  version = "20211102.0";
+  sha256 = "sha256-sSXT6D4JSrk3dA7kVaxfKkzOMBpqXQb0WbMYWG+nGwk=";
 }
diff --git a/pkgs/development/libraries/abseil-cpp/generic.nix b/pkgs/development/libraries/abseil-cpp/generic.nix
new file mode 100644
index 000000000000..20dc1c3e8d9e
--- /dev/null
+++ b/pkgs/development/libraries/abseil-cpp/generic.nix
@@ -0,0 +1,41 @@
+# Version specific attributes
+{ version, sha256, patches ? (_: [ ]) }:
+# Generic attributes
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, static ? stdenv.hostPlatform.isStatic
+, cxxStandard ? null
+}:
+
+stdenv.mkDerivation {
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
+  patches = patches fetchpatch;
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
+  ] ++ lib.optionals (cxxStandard != null) [
+    "-DCMAKE_CXX_STANDARD=${cxxStandard}"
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
index 9bed2d26cef9..647a8d53c247 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2297,7 +2297,9 @@ with pkgs;
     cudaSupport = config.cudaSupport or false;
   };
 
-  tensorflow-lite = callPackage ../development/libraries/science/math/tensorflow-lite { };
+  tensorflow-lite = callPackage ../development/libraries/science/math/tensorflow-lite {
+    abseil-cpp = abseil-cpp_20210324;
+  };
 
   tezos-rust-libs = callPackage ../development/libraries/tezos-rust-libs { };
 
@@ -15947,6 +15949,7 @@ with pkgs;
   aalib = callPackage ../development/libraries/aalib { };
 
   abseil-cpp = callPackage ../development/libraries/abseil-cpp { };
+  abseil-cpp_20210324 = callPackage ../development/libraries/abseil-cpp/20210324.nix { };
 
   accountsservice = callPackage ../development/libraries/accountsservice { };
 
@@ -21950,6 +21953,7 @@ with pkgs;
 
   # Fails to compile with boost <= 1.72
   rippled = callPackage ../servers/rippled {
+    abseil-cpp = abseil-cpp_20210324;
     boost = boost172;
   };
 
@@ -32239,7 +32243,7 @@ with pkgs;
     python = python3;
     # or-tools builds with -std=c++17, so abseil-cpp must
     # also be built that way
-    abseil-cpp = abseil-cpp.override {
+    abseil-cpp = abseil-cpp_20210324.override {
       static = true;
       cxxStandard = "17";
     };
