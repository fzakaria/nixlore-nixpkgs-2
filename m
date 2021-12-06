From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] python3Packages.colcon-library-path: init at 0.2.1
Date: Mon, 06 Dec 2021 19:45:56 +0000
Message-ID: <149113.patch.2533c46bd0e4@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/2533c46bd0e435570441d529eb6ffbacedb43023
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-library-path/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-library-path/default.nix

diff --git a/pkgs/development/python-modules/colcon-library-path/default.nix b/pkgs/development/python-modules/colcon-library-path/default.nix
new file mode 100644
index 000000000000..2335a8b32a24
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-library-path/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchgit, buildPythonPackage, colcon-core }:
+
+buildPythonPackage rec {
+  pname = "colcon-library-path";
+  version = "0.2.1";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-library-path.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "luLecQcF+saB1JlIuCd6qXVyE9EAYvNjIRLaM7ECWb8=";
+  };
+
+  propagatedBuildInputs = [ colcon-core ];
+
+  # Tests are disabled because the only
+  # tests are flake8 and spellcheck, which aren't functional tests
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-library-path";
+    description = "An extension for colcon-core to set an environment variable to find shared libraries at runtime.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39ee85275f0b..801f4047aff8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1685,6 +1685,8 @@ in {
 
   colcon-devtools = callPackage ../development/python-modules/colcon-devtools { };
 
+  colcon-library-path = callPackage ../development/python-modules/colcon-library-path { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
