From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] python3Packages.colcon-defaults: init at 0.2.5
Date: Mon, 06 Dec 2021 19:45:54 +0000
Message-ID: <149113.patch.13cd7ae7939c@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/13cd7ae7939c201229c2b5bd9a29ca5a268be7a8
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-defaults/default.nix               | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-defaults/default.nix

diff --git a/pkgs/development/python-modules/colcon-defaults/default.nix b/pkgs/development/python-modules/colcon-defaults/default.nix
new file mode 100644
index 000000000000..eee928d0dc02
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-defaults/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core, pyyaml }:
+
+buildPythonPackage rec {
+  pname = "colcon-defaults";
+  version = "0.2.5";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-defaults.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "R1gUlmMu5QDl0FX/6GzgjijRXXVE3KOi5jw6l12QlZI=";
+  };
+
+  propagatedBuildInputs = [ colcon-core pyyaml ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-defaults";
+    description = "An extension for colcon-core to provide custom default values for the command line arguments from a configuration file.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56bd0e6f261d..67900ec45cf9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1681,6 +1681,8 @@ in {
 
   colcon-core = callPackage ../development/python-modules/colcon-core { };
 
+  colcon-defaults = callPackage ../development/python-modules/colcon-defaults { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
