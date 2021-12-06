From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] python3Packages.colcon-bash: init at 0.4.2
Date: Mon, 06 Dec 2021 19:45:53 +0000
Message-ID: <149113.patch.d07c51656514@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/d07c5165651430462f362b68a56be0907c5d2e20
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-bash/default.nix    | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-bash/default.nix

diff --git a/pkgs/development/python-modules/colcon-bash/default.nix b/pkgs/development/python-modules/colcon-bash/default.nix
new file mode 100644
index 000000000000..4521bb6bc23c
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-bash/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-bash";
+  version = "0.4.2";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-bash.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "2VLwcEPuuLYd9WwdrPV7qQYOjTV6hBHdS4PRj/G/CYA=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-bash";
+    description = "An extension for colcon-core to provide Bash scripts.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22566b9b3e06..56bd0e6f261d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1677,6 +1677,8 @@ in {
 
   colcon-argcomplete = callPackage ../development/python-modules/colcon-argcomplete { };
 
+  colcon-bash = callPackage ../development/python-modules/colcon-bash { };
+
   colcon-core = callPackage ../development/python-modules/colcon-core { };
 
   collections-extended = callPackage ../development/python-modules/collections-extended { };
