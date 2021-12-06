From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] python3Packages.colcon-python-setup-py: init at 0.2.7
Date: Mon, 06 Dec 2021 19:46:04 +0000
Message-ID: <149113.patch.98b731df69f6@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/98b731df69f6c31ce2fa41d77592370a92da8f89
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-python-setup-py/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-python-setup-py/default.nix

diff --git a/pkgs/development/python-modules/colcon-python-setup-py/default.nix b/pkgs/development/python-modules/colcon-python-setup-py/default.nix
new file mode 100644
index 000000000000..9ebc58527e58
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-python-setup-py/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-python-setup-py";
+  version = "0.2.7";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-python-setup-py.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "Rhvi5CcEAeZ4q1Iicj0GYNf7mfy4TbOXJiawgVYJ854=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-python-setup-py";
+    description = "An extension for colcon-core to identify packages with a setup.py file.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce493cd0f9a6..e9eddd7be8bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1701,6 +1701,8 @@ in {
 
   colcon-powershell = callPackage ../development/python-modules/colcon-powershell { };
 
+  colcon-python-setup-py = callPackage ../development/python-modules/colcon-python-setup-py { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
