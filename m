From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] python3Packages.colcon-pkg-config: init at 0.1.0
Date: Mon, 06 Dec 2021 19:46:06 +0000
Message-ID: <149113.patch.82cf623a1e3e@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/82cf623a1e3e0d096d66a0341fe1f95cc2dbb2c7
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-pkg-config/default.nix             | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-pkg-config/default.nix

diff --git a/pkgs/development/python-modules/colcon-pkg-config/default.nix b/pkgs/development/python-modules/colcon-pkg-config/default.nix
new file mode 100644
index 000000000000..e3144ebc89b9
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-pkg-config/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-pkg-config";
+  version = "0.1.0";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-pkg-config.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "I+ttyGs9cfI6fuLsrlhmPWagU5DxamAAyGbfdfCH5d4=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-pkg-config";
+    description = "An extension for colcon-core to set an environment variable to find pkg-config files.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ed5a6c625c3..2dfe44388a33 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1699,6 +1699,8 @@ in {
 
   colcon-parallel-executor = callPackage ../development/python-modules/colcon-parallel-executor { };
 
+  colcon-pkg-config = callPackage ../development/python-modules/colcon-pkg-config { };
+
   colcon-powershell = callPackage ../development/python-modules/colcon-powershell { };
 
   colcon-python-setup-py = callPackage ../development/python-modules/colcon-python-setup-py { };
