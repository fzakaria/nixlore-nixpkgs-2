From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] python3Packages.colcon-parallel-executor: init at 0.2.4
Date: Mon, 06 Dec 2021 19:46:02 +0000
Message-ID: <149113.patch.5b7dd8fd8787@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/5b7dd8fd87870af5a9ad2d499eb4285b5985ce0e
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-parallel-executor/default.nix      | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-parallel-executor/default.nix

diff --git a/pkgs/development/python-modules/colcon-parallel-executor/default.nix b/pkgs/development/python-modules/colcon-parallel-executor/default.nix
new file mode 100644
index 000000000000..0e20a8ff210c
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-parallel-executor/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-parallel-executor";
+  version = "0.2.4";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-parallel-executor.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "Ou0dEAgaHyzVqRxyPAyvIbG8pLqImbCybtLwNgZyTKs=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-parallel-executor";
+    description = "An extension for colcon-core to process packages in parallel.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7953e5510918..0e8e731a56f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1697,6 +1697,8 @@ in {
 
   colcon-package-selection = callPackage ../development/python-modules/colcon-package-selection { };
 
+  colcon-parallel-executor = callPackage ../development/python-modules/colcon-parallel-executor { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
