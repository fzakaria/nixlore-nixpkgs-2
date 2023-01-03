From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] orange-canvas-core: init at 0.1.28
Date: Tue, 03 Jan 2023 22:00:34 +0000
Message-ID: <208939.patch.92fe78ca736e@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/92fe78ca736e2a73b909db5f2f147e61604f9687
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../orange-canvas-core/default.nix            | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/orange-canvas-core/default.nix

diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
new file mode 100644
index 000000000000..943d1fe894aa
--- /dev/null
+++ b/pkgs/development/python-modules/orange-canvas-core/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, setuptools-scm
+, anyqt
+, cachecontrol
+, CommonMark
+, dictdiffer
+, docutils
+, lockfile
+, qasync
+}:
+
+buildPythonPackage rec {
+  pname = "orange-canvas-core";
+  version = "0.1.28";
+  format = "setuptools";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "biolab";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-9ozjQQK6xJC1qf8tBWLEfnLMLH5Gdqv6ST7zwk6ox+0=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    anyqt
+    cachecontrol
+    CommonMark
+    dictdiffer
+    docutils
+    lockfile
+    qasync
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "orangecanvas" ];
+
+  meta = with lib; {
+    description = "A framework for building graphical user interfaces for editing workflows";
+    longDescription = ''
+      It is a component used to build the Orange Canvas (http://orange.biolab.si) data-mining application
+      (for which it was developed in the first place).
+    '';
+    homepage = "https://orangedatamining.com/";
+    changelog = "https://github.com/biolab/orange-canvas-core/releases/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d1f75d0bd7b..37518b2fdf2b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6602,6 +6602,8 @@ self: super: with self; {
 
   oralb-ble = callPackage ../development/python-modules/oralb-ble { };
 
+  orange-canvas-core = callPackage ../development/python-modules/orange-canvas-core { };
+
   orderedmultidict = callPackage ../development/python-modules/orderedmultidict { };
 
   ordered-set = callPackage ../development/python-modules/ordered-set { };
