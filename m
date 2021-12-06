From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] python3Packages.colcon-test-result: init at 0.3.8
Date: Mon, 06 Dec 2021 19:46:08 +0000
Message-ID: <149113.patch.61cdb344e71f@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/61cdb344e71f0cc8b6a3247a955b9231a42f1f8c
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-test-result/default.nix            | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-test-result/default.nix

diff --git a/pkgs/development/python-modules/colcon-test-result/default.nix b/pkgs/development/python-modules/colcon-test-result/default.nix
new file mode 100644
index 000000000000..97336bfabca6
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-test-result/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-test-result";
+  version = "0.3.8";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-test-result.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "PJ6I+kMcJJcgOd3ILLLfZit8dPoOebYtha5lcvQDt8o=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-test-result";
+    description = "An extension for colcon-core to provide information about the test results.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4af9917ef6d9..a659a83d3fcc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1709,6 +1709,8 @@ in {
 
   colcon-recursive-crawl = callPackage ../development/python-modules/colcon-recursive-crawl { };
 
+  colcon-test-result = callPackage ../development/python-modules/colcon-test-result { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
