From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] python3Packages.colcon-powershell: init at 0.3.6
Date: Mon, 06 Dec 2021 19:46:03 +0000
Message-ID: <149113.patch.78e018f7602b@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/78e018f7602b77455be3ce4f1b27f9feedca0c51
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-powershell/default.nix             | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-powershell/default.nix

diff --git a/pkgs/development/python-modules/colcon-powershell/default.nix b/pkgs/development/python-modules/colcon-powershell/default.nix
new file mode 100644
index 000000000000..d5ac2a1ebacd
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-powershell/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-powershell";
+  version = "0.3.6";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-powershell.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "AOnW+mQLF32b5DrkYvuDIX6RxFB3ywbc+GeaWW/rehs=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-powershell";
+    description = "An extension for colcon-core to provide PowerShell scripts.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e8e731a56f7..ce493cd0f9a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1699,6 +1699,8 @@ in {
 
   colcon-parallel-executor = callPackage ../development/python-modules/colcon-parallel-executor { };
 
+  colcon-powershell = callPackage ../development/python-modules/colcon-powershell { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
