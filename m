From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] python3Packages.colcon-devtools: init at 0.2.2
Date: Mon, 06 Dec 2021 19:45:55 +0000
Message-ID: <149113.patch.a326d4a882dc@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/a326d4a882dc736a5939602f03bade52f6d4a128
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-devtools/default.nix               | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-devtools/default.nix

diff --git a/pkgs/development/python-modules/colcon-devtools/default.nix b/pkgs/development/python-modules/colcon-devtools/default.nix
new file mode 100644
index 000000000000..92858c962903
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-devtools/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-devtools";
+  version = "0.2.2";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-devtools.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "fvoBWmel4m0vdO4tkltYAe4M14NhsLRp2oKUGroKFSQ=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-devtools";
+    description = "An extension for colcon-core to provide information about the plugin system.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67900ec45cf9..39ee85275f0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1683,6 +1683,8 @@ in {
 
   colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
 
+  colcon-devtools = callPackage ../development/python-modules/colcon-devtools { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
