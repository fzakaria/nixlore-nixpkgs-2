From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] orange-widget-base: init at 4.19.0
Date: Tue, 03 Jan 2023 22:00:35 +0000
Message-ID: <208939.patch.8af477458c27@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/8af477458c275526252460035bc876f1342a8134
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../orange-widget-base/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/orange-widget-base/default.nix

diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
new file mode 100644
index 000000000000..11528585b4fe
--- /dev/null
+++ b/pkgs/development/python-modules/orange-widget-base/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, pyqt-builder
+, setuptools
+, setuptools-scm
+, matplotlib
+, orange-canvas-core
+, pyqt5
+, pyqtgraph
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "orange-widget-base";
+  version = "4.19.0";
+  format = "setuptools";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "biolab";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-lC//xD+S8VB597rTcYscdat/ydUCq3nEjGAjQ7obMxY=";
+  };
+
+  buildInputs = [ pyqt-builder ];
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [
+    matplotlib
+    orange-canvas-core
+    pyqt5
+    pyqtgraph
+    typing-extensions
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Provides a base widget component for a interactive GUI based workflow";
+    longDescription = "It is primarily used in the Orange data mining application.";
+    homepage = "https://orangedatamining.com/";
+    changelog = "https://github.com/biolab/orange-widget-base/releases/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37518b2fdf2b..fb175de7bb65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6604,6 +6604,8 @@ self: super: with self; {
 
   orange-canvas-core = callPackage ../development/python-modules/orange-canvas-core { };
 
+  orange-widget-base = callPackage ../development/python-modules/orange-widget-base { };
+
   orderedmultidict = callPackage ../development/python-modules/orderedmultidict { };
 
   ordered-set = callPackage ../development/python-modules/ordered-set { };
