From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] python3Packages.colcon-metadata: init at 0.2.5
Date: Mon, 06 Dec 2021 19:45:57 +0000
Message-ID: <149113.patch.730f1145c4e7@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/730f1145c4e769b7397020d482997588ce529558
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-metadata/default.nix               | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-metadata/default.nix

diff --git a/pkgs/development/python-modules/colcon-metadata/default.nix b/pkgs/development/python-modules/colcon-metadata/default.nix
new file mode 100644
index 000000000000..5ead9db6b935
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-metadata/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core, pyyaml }:
+
+buildPythonPackage rec {
+  pname = "colcon-metadata";
+  version = "0.2.5";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-metadata.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "pNbE+KVkVln9rLoJH7jH+s6f8y8a/v0YRIeIRxzsEI8=";
+  };
+
+  propagatedBuildInputs = [ colcon-core pyyaml ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-metadata";
+    description = "An extension for colcon-core to fetch and manage package metadata from repositories.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 801f4047aff8..469f8c6c906c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1687,6 +1687,8 @@ in {
 
   colcon-library-path = callPackage ../development/python-modules/colcon-library-path { };
 
+  colcon-metadata = callPackage ../development/python-modules/colcon-metadata { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
