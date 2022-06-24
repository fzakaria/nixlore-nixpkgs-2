From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] init python3Packages.qasync at 0.23.0
Date: Fri, 24 Jun 2022 23:39:28 +0000
Message-ID: <178901.patch.a2b1e3cc6bfd@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/a2b1e3cc6bfdd4a77dcdfd6e14c9c896978bc708
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qasync/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/qasync/default.nix

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
new file mode 100644
index 000000000000..25d95156a5fb
--- /dev/null
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pyside2
+, pytest
+}:
+
+buildPythonPackage rec {
+  version =  "0.23.0";
+  src = fetchFromGitHub {
+    owner = "CabbageDevelopment";
+    repo = "qasync";
+    rev = "58882735229b0d17836621d7d09ce02a6f80789d";
+    sha256 = "sha256-2wustBtShydCXM5L5IQbOaZ2BfGxbIPwLZ8sRfxFnM4=";
+  };
+
+  pname = "qasync";
+
+  propagatedBuildInputs = [ pyside2 ];
+
+  # sigabrt
+  # checkInputs = [pytest];
+  # checkPhase = ''
+  #   pytest
+  # '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "qasync allows coroutines to be used in PyQt/PySide applications by providing an implementation of the PEP 3156 event-loop.";
+    homepage = "https://github.com/CabbageDevelopment/qasync";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [rrix];
+    license = with licenses; [ lgpl21 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8ea4d0a3caf3..f359784aa041 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8966,6 +8966,8 @@ in {
 
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
+  qasync = callPackage ../development/python-modules/qasync { };
+
   qcelemental = callPackage ../development/python-modules/qcelemental { };
 
   qcengine = callPackage ../development/python-modules/qcengine { };
