From: "nkalupahana" <avishkank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] python3Packages.colcon-core: init at 0.6.1
Date: Mon, 06 Dec 2021 19:45:51 +0000
Message-ID: <149113.patch.27e5f8eef713@nixpkgs.nixlore.dev>
In-Reply-To: <149113@nixpkgs.nixlore.dev>
References: <149113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149113/commits/27e5f8eef7134674fc063e4bca7ede48727a1e23
X-GitHub-Login: nkalupahana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/colcon-core/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-core/default.nix

diff --git a/pkgs/development/python-modules/colcon-core/default.nix b/pkgs/development/python-modules/colcon-core/default.nix
new file mode 100644
index 000000000000..3c84a6fc08fd
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-core/default.nix
@@ -0,0 +1,28 @@
+{ lib, fetchgit, buildPythonPackage, coloredlogs, empy, pytest, pytest-cov, pytest-repeat, pytest-rerunfailures, distlib, mock, flake8, pydocstyle }:
+
+buildPythonPackage rec {
+  pname = "colcon-core";
+  version = "0.6.1";
+  src = fetchgit {
+    url = "https://github.com/colcon/colcon-core.git";
+    rev = "refs/tags/${version}";
+    deepClone = true;
+    sha256 = "/T4wm/GAscYNoCeDWM/Fg1cznzk0bb0c2saIA4HTIbQ=";
+  };
+  propagatedBuildInputs = [ coloredlogs empy distlib pytest pytest-repeat pytest-cov pytest-rerunfailures pydocstyle ];
+
+  postPatch = ''
+    # Remove test that relies on esoteric spell checker
+    # that isn't important for testing code functionality
+    rm test/test_spell_check.py;
+  '';
+
+  checkInputs = [ pytest mock flake8 ];
+  checkPhase = "pytest test";
+  meta = with lib; {
+    homepage = "https://github.com/colcon/colcon-core";
+    description = "Command line tool to build sets of software packages.";
+    maintainers = with maintainers; [ nkalupahana ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b05183e99425..7bad0171c00b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1675,6 +1675,8 @@ in {
 
   colander = callPackage ../development/python-modules/colander { };
 
+  colcon-core = callPackage ../development/python-modules/colcon-core { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   colorama = callPackage ../development/python-modules/colorama { };
