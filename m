From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python3Packages.sphinx-panels: init at 0.5.2
Date: Thu, 26 Nov 2020 14:06:07 +0000
Message-ID: <105036.patch.078bd05223b0@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/078bd05223b04d83a03cd094790494d33a611657
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-panels/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-panels/default.nix

diff --git a/pkgs/development/python-modules/sphinx-panels/default.nix b/pkgs/development/python-modules/sphinx-panels/default.nix
new file mode 100644
index 000000000000..cda6233ca042
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-panels/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, docutils
+, sphinx
+, importlib-resources
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-panels";
+  version = "0.5.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b7b3faa05f37b7318fd14cd85c4effa1ab905dfc8bed236a63978565ea461ae4";
+  };
+
+  # # Package conditions to handle
+  # # might have to sed setup.py and egg.info in patchPhase
+  # # sed -i "s/<package>.../<package>/"
+  # sphinx>=2,<4
+  # importlib-resources~=3.0.0; python_version < "3.7"
+  # # Extra packages (may not be necessary)
+  # sphinx-rtd-theme # themes
+  # pydata-sphinx-theme~=0.4.0 # themes
+  # sphinx-book-theme~=0.0.36 # themes
+  # myst-parser~=0.12.9 # themes
+  # pre-commit~=2.7.0 # code_style
+  # pytest~=6.0.1 # testing
+  # pytest-regressions~=2.0.1 # testing
+  # sphinx-autobuild # live-dev
+  # web-compile~=0.2.0 # live-dev
+  propagatedBuildInputs = [
+    docutils
+    sphinx
+    importlib-resources
+  ];
+
+  meta = with lib; {
+    description = "A sphinx extension for creating panels in a grid layout";
+    homepage = https://github.com/executablebooks/sphinx-panels;
+    license = licenses.mit;
+    # maintainers = [ maintainers. ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1b7196f5efd..08d1b3e698a0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6850,6 +6850,8 @@ in {
 
   sphfile = callPackage ../development/python-modules/sphfile { };
 
+  sphinx-panels = callPackage ../development/python-modules/sphinx-panels { };
+
   sphinx-thebe = callPackage ../development/python-modules/sphinx-thebe { };
 
   sphinx-togglebutton = callPackage ../development/python-modules/sphinx-togglebutton { };
