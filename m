From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] qasync: init at 0.19.0
Date: Tue, 03 Jan 2023 22:00:33 +0000
Message-ID: <208939.patch.d418ade7c4c2@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939/commits/d418ade7c4c211dff37e935d03439b241c40511c
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qasync/default.nix         | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/qasync/default.nix

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
new file mode 100644
index 000000000000..134f0c7479f2
--- /dev/null
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, pyqt-builder
+, setuptools
+, setuptools-scm
+, pyqt5
+}:
+
+buildPythonPackage rec {
+  pname = "qasync";
+  version = "0.19.0";
+  format = "setuptools";
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "CabbageDevelopment";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-xGAUAyOq+ELwzMGbLLmXijxLG8pv4a6tPvfAVOt1YwU=";
+  };
+
+  buildInputs = [ pyqt-builder ];
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = [ pyqt5 ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "qasync" ];
+
+  meta = with lib; {
+    description = "Allows coroutines to be used in PyQt/PySide applications by providing an implementation \
+      of the PEP 3156 event-loop";
+    homepage = "https://github.com/CabbageDevelopment/qasync";
+    changelog = "https://github.com/CabbageDevelopment/qasync/releases/tag/v${version}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ totoroot ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f37ea993d8a7..6d1f75d0bd7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9548,6 +9548,8 @@ self: super: with self; {
 
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
+  qasync = callPackage ../development/python-modules/qasync { };
+
   qcelemental = callPackage ../development/python-modules/qcelemental { };
 
   qcengine = callPackage ../development/python-modules/qcengine { };
