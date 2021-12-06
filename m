From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] python3Packages.colcon-package-selection: init at 0.2.10
Date: Mon, 06 Dec 2021 19:46:01 +0000
Message-ID: <149113.patch.85849c8b9d9b@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/85849c8b9d9b7f8bcc3eff7bbbb2200e45bbabea
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-package-selection/default.nix      | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-package-selection/default.nix

diff --git a/pkgs/development/python-modules/colcon-package-selection/default.nix b/pkgs/development/python-modules/colcon-package-selection/default.nix
new file mode 100644
index 000000000000..32c8a1383126
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-package-selection/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-package-selection";
+  version = "0.2.10";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-package-selection.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "KhvvKs5QUBthc5Zi7IqCcFAb5o1LjtOnYfN7fwj7s5k=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-package-selection";
+    description = "An extension for colcon-core to select a subset of packages for processing.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f34b49ef2ac6..7953e5510918 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1695,6 +1695,8 @@ in {
 
   colcon-package-information = callPackage ../development/python-modules/colcon-package-information { };
 
+  colcon-package-selection = callPackage ../development/python-modules/colcon-package-selection { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
