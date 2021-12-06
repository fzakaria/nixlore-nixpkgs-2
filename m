From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] python3Packages.colcon-ros: init at 0.3.21
Date: Mon, 06 Dec 2021 19:46:12 +0000
Message-ID: <149113.patch.cfe7aee4df00@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/cfe7aee4df00c523434e90e0434673c80ace2a83
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-ros/default.nix     | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-ros/default.nix

diff --git a/pkgs/development/python-modules/colcon-ros/default.nix b/pkgs/development/python-modules/colcon-ros/default.nix
new file mode 100644
index 000000000000..870918584b8b
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-ros/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, pytest, colcon-core, colcon-recursive-crawl, catkin_pkg, colcon-pkg-config, colcon-cmake, colcon-python-setup-py }:
+
+buildPythonPackage rec {
+  pname = "colcon-ros";
+  version = "0.3.21";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-ros.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "BnlXCO4yTtmyMfvIK8pj/M2NAP1CpGbk77PFsNlwlf0=";
+  };
+
+  propagatedBuildInputs = [ colcon-core colcon-recursive-crawl catkin_pkg colcon-pkg-config colcon-cmake colcon-python-setup-py ];
+
+  # Run only functional test
+  checkInputs = [ pytest ];
+  checkPhase = "pytest test/test_dependency_metadata.py";
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-ros";
+    description = "An extension for colcon-core to support ROS packages.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 995933ee27cc..631c9b3c6c8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1713,6 +1713,8 @@ in {
 
   colcon-recursive-crawl = callPackage ../development/python-modules/colcon-recursive-crawl { };
 
+  colcon-ros = callPackage ../development/python-modules/colcon-ros { };
+
   colcon-test-result = callPackage ../development/python-modules/colcon-test-result { };
 
   colcon-zsh = callPackage ../development/python-modules/colcon-zsh { };
