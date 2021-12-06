From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] python3Packages.catkin_pkg: init at 0.4.24
Date: Mon, 06 Dec 2021 19:46:07 +0000
Message-ID: <149113.patch.2f759a949146@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/2f759a94914680147361f425bd575a692bf96fbb
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/catkin_pkg/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/catkin_pkg/default.nix

diff --git a/pkgs/development/python-modules/catkin_pkg/default.nix b/pkgs/development/python-modules/catkin_pkg/default.nix
new file mode 100644
index 000000000000..8cb3387872b5
--- /dev/null
+++ b/pkgs/development/python-modules/catkin_pkg/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchgit, buildPythonPackage, docutils, python-dateutil, pyparsing, mock, flake8 }:
+
+buildPythonPackage rec {
+  pname = "catkin_pkg";
+  version = "0.4.24";
+  src = fetchgit {
+    url = "https://github.com/ros-infrastructure/catkin_pkg.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "+M3lZbpVIsHilPxBvf5g1F+FK4XOs3paqQht99Q899k=";
+  };
+
+  propagatedBuildInputs = [ docutils python-dateutil pyparsing ];
+  checkInputs = [ mock flake8 ];
+
+  meta = with lib; {
+    homepage = "https://github.com/ros-infrastructure/catkin_pkg";
+    description = "Standalone Python library for the Catkin package system.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2dfe44388a33..4af9917ef6d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1417,6 +1417,8 @@ in {
 
   catboost = callPackage ../development/python-modules/catboost { };
 
+  catkin_pkg = callPackage ../development/python-modules/catkin_pkg { };
+
   cattrs = callPackage ../development/python-modules/cattrs { };
 
   cbeams = callPackage ../misc/cbeams { };
