From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] python3Packages.colcon-cmake: init at 0.2.26
Date: Mon, 06 Dec 2021 19:46:09 +0000
Message-ID: <149113.patch.f2a5fcfa25db@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/f2a5fcfa25dbb997f6eb81acd61326ae19d1cef6
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-cmake/default.nix   | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-cmake/default.nix

diff --git a/pkgs/development/python-modules/colcon-cmake/default.nix b/pkgs/development/python-modules/colcon-cmake/default.nix
new file mode 100644
index 000000000000..242166117da7
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-cmake/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core, colcon-library-path, colcon-test-result, pytest }:
+
+buildPythonPackage rec {
+  pname = "colcon-cmake";
+  version = "0.2.26";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-cmake.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "H8jKNTXDd3HW8FLejgUlmhW1DQXXrZ/HOcHTrhol3ms=";
+  };
+
+  propagatedBuildInputs = [ colcon-core colcon-library-path colcon-test-result ];
+
+  # Run only functional test
+  checkInputs = [ pytest ];
+  checkPhase = "pytest test/test_parse_cmake_version.py";
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-cmake";
+    description = "An extension for colcon-core to support CMake projects.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a659a83d3fcc..10263cf4a8d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1681,6 +1681,8 @@ in {
 
   colcon-bash = callPackage ../development/python-modules/colcon-bash { };
 
+  colcon-cmake = callPackage ../development/python-modules/colcon-cmake { };
+  
   colcon-core = callPackage ../development/python-modules/colcon-core { };
 
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
