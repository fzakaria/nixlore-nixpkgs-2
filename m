From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] opensfm: move src and patches closer together
Date: Fri, 31 Dec 2021 15:49:40 +0000
Message-ID: <152957.patch.0190228ad140@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957/commits/0190228ad140ef40fc9a0493977a7841a4bd944b
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opensfm/default.nix        | 40 ++++++++++---------
 1 file changed, 21 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index b8d874e91e42..e9e3428d4848 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -45,6 +45,27 @@ buildPythonPackage rec {
     # FIXME: rm
     fetchSubmodules = true;
   };
+  patches = [
+    ./fix-cmake.patch
+    ./fix-scripts.patch
+  ];
+  postPatch = ''
+    # Use upstream means of discovery instead
+    # (exported cmake targets and pkg-config).
+    # Also see the ./fix-cmake.patch
+    rm opensfm/src/cmake/FindEigen.cmake
+    rm opensfm/src/cmake/FindCeres.cmake
+    rm opensfm/src/cmake/FindGlog.cmake
+    rm opensfm/src/cmake/FindGflags.cmake
+    rm -rf opensfm/src/third_party/gtest
+
+    # HAHOG is the default descriptor.
+    # We'll test both HAHOG and SIFT because this is
+    # where segfaults might be introduced in future
+    echo 'feature_type: SIFT' >> data/berlin/config.yaml
+    echo 'feature_type: HAHOG' >> data/lund/config.yaml
+  '';
+
   nativeBuildInputs = [ cmake pkg-config sphinx ];
   buildInputs = [
     opencv
@@ -82,26 +103,7 @@ buildPythonPackage rec {
     "-Bcmake_build"
     "-Sopensfm/src"
   ];
-  patches = [
-    ./fix-cmake.patch
-    ./fix-scripts.patch
-  ];
-  postPatch = ''
-    # Use upstream means of discovery instead
-    # (exported cmake targets and pkg-config).
-    # Also see the ./fix-cmake.patch
-    rm opensfm/src/cmake/FindEigen.cmake
-    rm opensfm/src/cmake/FindCeres.cmake
-    rm opensfm/src/cmake/FindGlog.cmake
-    rm opensfm/src/cmake/FindGflags.cmake
-    rm -rf opensfm/src/third_party/gtest
 
-    # HAHOG is the default descriptor.
-    # We'll test both HAHOG and SIFT because this is
-    # where segfaults might be introduced in future
-    echo 'feature_type: SIFT' >> data/berlin/config.yaml
-    echo 'feature_type: HAHOG' >> data/lund/config.yaml
-  '';
   pythonImportsCheck = [ "opensfm" ];
 
   meta = {
