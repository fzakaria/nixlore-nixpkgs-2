From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] python3Packages.colcon-recursive-crawl: init at 0.2.1
Date: Mon, 06 Dec 2021 19:46:05 +0000
Message-ID: <149113.patch.c9264d21fcad@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/c9264d21fcadac3e3cfbd4fcedaeabfe384e2df7
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-recursive-crawl/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-recursive-crawl/default.nix

diff --git a/pkgs/development/python-modules/colcon-recursive-crawl/default.nix b/pkgs/development/python-modules/colcon-recursive-crawl/default.nix
new file mode 100644
index 000000000000..e060146dd6f9
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-recursive-crawl/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-recursive-crawl";
+  version = "0.2.1";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-recursive-crawl.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "idEncvPl6hFp650yV16lhApADmCK+qh1UM8XcviwUMQ=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-recursive-crawl";
+    description = "An extension for colcon-core to recursively crawl for packages.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9eddd7be8bb..6ed5a6c625c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1703,6 +1703,8 @@ in {
 
   colcon-python-setup-py = callPackage ../development/python-modules/colcon-python-setup-py { };
 
+  colcon-recursive-crawl = callPackage ../development/python-modules/colcon-recursive-crawl { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
