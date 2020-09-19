From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.yq: repackage as library, convert to application, fix tests
Date: Sat, 19 Sep 2020 14:32:39 +0000
Message-ID: <98282.patch.e2283652588f@nixpkgs.nixlore.dev>
In-Reply-To: <98282@nixpkgs.nixlore.dev>
References: <98282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98282/commits/e2283652588f41d66540cd963e8445ef8ff79be2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/yq/default.nix | 55 +++++++++++++++++++
 pkgs/development/tools/yq/default.nix         | 44 ---------------
 pkgs/top-level/all-packages.nix               |  5 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 58 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/python-modules/yq/default.nix
 delete mode 100644 pkgs/development/tools/yq/default.nix

diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
new file mode 100644
index 000000000000..3640023b10f4
--- /dev/null
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pkgs
+, argcomplete
+, pyyaml
+, xmltodict
+# Test inputs
+, coverage
+, flake8
+, jq
+, pytest
+, toml
+}:
+
+buildPythonPackage rec {
+  pname = "yq";
+  version = "2.10.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1h6nnkp53mm4spwy8nyxwvh9j6p4lxvf20j4bgjskhnhaw3jl9gn";
+  };
+
+  postPatch = ''
+    substituteInPlace test/test.py --replace "expect_exit_codes={0} if sys.stdin.isatty() else {2}" "expect_exit_codes={0}"
+  '';
+
+  propagatedBuildInputs = [
+    pyyaml
+    xmltodict
+    argcomplete
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+   pytest
+   coverage
+   flake8
+   pkgs.jq
+   toml
+  ];
+
+  checkPhase = "pytest ./test/test.py";
+
+  pythonImportsCheck = [ "yq" ];
+
+  meta = with lib; {
+    description = "Command-line YAML processor - jq wrapper for YAML documents.";
+    homepage = "https://github.com/kislyuk/yq";
+    license = [ licenses.asl20 ];
+    maintainers = [ maintainers.womfoo ];
+  };
+}
diff --git a/pkgs/development/tools/yq/default.nix b/pkgs/development/tools/yq/default.nix
deleted file mode 100644
index cfca8a32f93f..000000000000
--- a/pkgs/development/tools/yq/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchPypi
-, argcomplete
-, pyyaml
-, xmltodict
-# Test inputs
-, coverage
-, flake8
-, jq
-, pytest
-, toml
-}:
-
-buildPythonApplication rec {
-  pname = "yq";
-  version = "2.10.1";
-
-  propagatedBuildInputs = [ pyyaml xmltodict jq argcomplete ];
-
-  doCheck = true;
-
-  checkInputs = [
-   pytest
-   coverage
-   flake8
-   jq
-   toml
-  ];
-
-  checkPhase = "pytest ./test/test.py";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1h6nnkp53mm4spwy8nyxwvh9j6p4lxvf20j4bgjskhnhaw3jl9gn";
-  };
-
-  meta = with lib; {
-    description = "Command-line YAML processor - jq wrapper for YAML documents.";
-    homepage = "https://github.com/kislyuk/yq";
-    license = [ licenses.asl20 ];
-    maintainers = [ maintainers.womfoo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f636f0fd894e..5f7b750c9a1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11798,10 +11798,7 @@ in
 
   yodl = callPackage ../development/tools/misc/yodl { };
 
-  yq = callPackage ../development/tools/yq {
-    inherit (python3Packages)
-    buildPythonApplication fetchPypi argcomplete pyyaml xmltodict pytest coverage flake8 toml;
-  };
+  yq = python3.pkgs.toPythonApplication python3.pkgs.yq;
 
   yq-go = callPackage ../development/tools/yq-go { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2c471d97721..86e2faa238ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7614,6 +7614,8 @@ in {
 
   yowsup = callPackage ../development/python-modules/yowsup { };
 
+  yq = callPackage ../development/python-modules/yq { };
+
   yt = callPackage ../development/python-modules/yt { };
 
   yubico-client = callPackage ../development/python-modules/yubico-client { };
