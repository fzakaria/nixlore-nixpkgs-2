From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] python3Packages.colcon-cd: init at 0.1.1
Date: Mon, 06 Dec 2021 19:46:11 +0000
Message-ID: <149113.patch.31a6f99ec6cf@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/31a6f99ec6cf301f042b021e7034a36a2739ff55
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-cd/default.nix      | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-cd/default.nix

diff --git a/pkgs/development/python-modules/colcon-cd/default.nix b/pkgs/development/python-modules/colcon-cd/default.nix
new file mode 100644
index 000000000000..26bd7486054a
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-cd/default.nix
@@ -0,0 +1,24 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core, colcon-package-information }:
+
+buildPythonPackage rec {
+  pname = "colcon-cd";
+  version = "0.1.1";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-cd.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "pL+PSgHbfLmoGsHiQnPd3y/fW8xjy1DfFJdow5sXgG4=";
+  };
+
+  propagatedBuildInputs = [ colcon-core colcon-package-information ];
+
+  # Run only functional test
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-cd";
+    description = "A shell function for colcon-core to change the current working directory.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9359a7fcfc32..995933ee27cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1681,6 +1681,8 @@ in {
 
   colcon-bash = callPackage ../development/python-modules/colcon-bash { };
 
+  colcon-cd = callPackage ../development/python-modules/colcon-cd { };
+
   colcon-cmake = callPackage ../development/python-modules/colcon-cmake { };
   
   colcon-core = callPackage ../development/python-modules/colcon-core { };
