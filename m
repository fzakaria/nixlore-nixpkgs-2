From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graspy: rename to graspologic
Date: Wed, 30 Sep 2020 16:28:15 +0000
Message-ID: <99183.patch.06d66d5efc39@nixpkgs.nixlore.dev>
In-Reply-To: <99183@nixpkgs.nixlore.dev>
References: <99183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99183/commits/06d66d5efc39a439241f63b8d5eebafaf178b9a1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graspologic/default.nix    | 49 +++++++++++++++++++
 .../python-modules/graspy/default.nix         | 49 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/python-modules/graspologic/default.nix
 delete mode 100644 pkgs/development/python-modules/graspy/default.nix

diff --git a/pkgs/development/python-modules/graspologic/default.nix b/pkgs/development/python-modules/graspologic/default.nix
new file mode 100644
index 000000000000..4fd6ccf19c57
--- /dev/null
+++ b/pkgs/development/python-modules/graspologic/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, isPy27
+, fetchFromGitHub
+, pytestCheckHook
+, pytestcov
+, hyppo
+, matplotlib
+, networkx
+, numpy
+, scikitlearn
+, scipy
+, seaborn
+}:
+
+buildPythonPackage rec {
+  pname = "graspologic";
+  version = "0.3";
+
+  disabled = isPy27;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "graspologic";
+    rev = "v${version}";
+    sha256 = "0lab76qiryxvwl6zrcikhnxil1xywl0wkkm2vzi4v9mdzpa7w29r";
+  };
+
+  propagatedBuildInputs = [
+    hyppo
+    matplotlib
+    networkx
+    numpy
+    scikitlearn
+    scipy
+    seaborn
+  ];
+
+  checkInputs = [ pytestCheckHook pytestcov ];
+  pytestFlagsArray = [ "tests" "--ignore=docs" ];
+  disabledTests = [ "gridplot_outputs" ];
+
+  meta = with lib; {
+    homepage = "https://graspy.neurodata.io";
+    description = "A package for graph statistical algorithms";
+    license = licenses.asl20;  # changing to `licenses.mit` in next release
+    maintainers = with maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/development/python-modules/graspy/default.nix b/pkgs/development/python-modules/graspy/default.nix
deleted file mode 100644
index 0281e6a97341..000000000000
--- a/pkgs/development/python-modules/graspy/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, buildPythonPackage
-, isPy27
-, fetchFromGitHub
-, pytestCheckHook
-, pytestcov
-, hyppo
-, matplotlib
-, networkx
-, numpy
-, scikitlearn
-, scipy
-, seaborn
-}:
-
-buildPythonPackage rec {
-  pname = "graspy";
-  version = "0.3";
-
-  disabled = isPy27;
-
-  src = fetchFromGitHub {
-    owner = "neurodata";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0lab76qiryxvwl6zrcikhnxil1xywl0wkkm2vzi4v9mdzpa7w29r";
-  };
-
-  propagatedBuildInputs = [
-    hyppo
-    matplotlib
-    networkx
-    numpy
-    scikitlearn
-    scipy
-    seaborn
-  ];
-
-  checkInputs = [ pytestCheckHook pytestcov ];
-  pytestFlagsArray = [ "tests" "--ignore=docs" ];
-  disabledTests = [ "gridplot_outputs" ];
-
-  meta = with lib; {
-    homepage = "https://graspy.neurodata.io";
-    description = "A package for graph statistical algorithms";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ bcdarwin ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 83df9f6a7993..95e819d96277 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2544,7 +2544,7 @@ in {
 
   grappelli_safe = callPackage ../development/python-modules/grappelli_safe { };
 
-  graspy = callPackage ../development/python-modules/graspy { };
+  graspologic = callPackage ../development/python-modules/graspologic { };
 
   greatfet = callPackage ../development/python-modules/greatfet { };
 
