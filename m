From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] python3Packages.colcon-argcomplete: init at 0.3.3
Date: Mon, 06 Dec 2021 19:45:52 +0000
Message-ID: <149113.patch.297d5227274a@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/297d5227274ace0abd7bc2fd6025cb669a39721d
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-argcomplete/default.nix            | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-argcomplete/default.nix

diff --git a/pkgs/development/python-modules/colcon-argcomplete/default.nix b/pkgs/development/python-modules/colcon-argcomplete/default.nix
new file mode 100644
index 000000000000..d2f51df8c598
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-argcomplete/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, argcomplete, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-argcomplete";
+  version = "0.3.3";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-argcomplete.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "3I/4ykJzcYXVatwjuDa8JyqWFbcVim7xp14S4UScRtA=";
+  };
+
+  propagatedBuildInputs = [ argcomplete colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-argcomplete";
+    description = "An extension for colcon-core to provide command line completion using argcomplete.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7bad0171c00b..22566b9b3e06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1675,6 +1675,8 @@ in {
 
   colander = callPackage ../development/python-modules/colander { };
 
+  colcon-argcomplete = callPackage ../development/python-modules/colcon-argcomplete { };
+
   colcon-core = callPackage ../development/python-modules/colcon-core { };
 
   collections-extended = callPackage ../development/python-modules/collections-extended { };
