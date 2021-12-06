From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] python3Packages.colcon-package-information: init at 0.3.3
Date: Mon, 06 Dec 2021 19:46:00 +0000
Message-ID: <149113.patch.e665008200ae@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/e665008200aed9289a0a3f6bcec61fd5444f42c1
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-package-information/default.nix    | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-package-information/default.nix

diff --git a/pkgs/development/python-modules/colcon-package-information/default.nix b/pkgs/development/python-modules/colcon-package-information/default.nix
new file mode 100644
index 000000000000..ab862e5acc07
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-package-information/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-package-information";
+  version = "0.3.3";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-package-information.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "f3MHXS2B1gM6CUpC6C6uPoJx+FPWznClJ4HoTM1ch1k=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-package-information";
+    description = "An extension for colcon-core to provide information about the packages.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f00eed416a2..f34b49ef2ac6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1693,6 +1693,8 @@ in {
 
   colcon-output = callPackage ../development/python-modules/colcon-output { };
 
+  colcon-package-information = callPackage ../development/python-modules/colcon-package-information { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
