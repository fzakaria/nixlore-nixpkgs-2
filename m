From: "Markus Mayr" <markus.mayr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.show-in-file-manager: init at 1.1.4
Date: Thu, 05 Jan 2023 12:26:39 +0000
Message-ID: <209154.patch.fb7144f0616f@nixpkgs.nixlore.dev>
In-Reply-To: <209154@nixpkgs.nixlore.dev>
References: <209154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209154/commits/fb7144f0616fd6d06179edccdedc418a66843b0a
X-GitHub-Login: marmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../show-in-file-manager/default.nix          | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/show-in-file-manager/default.nix

diff --git a/pkgs/development/python-modules/show-in-file-manager/default.nix b/pkgs/development/python-modules/show-in-file-manager/default.nix
new file mode 100644
index 000000000000..73f9a6fdaa58
--- /dev/null
+++ b/pkgs/development/python-modules/show-in-file-manager/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchPypi, buildPythonPackage
+, python3Packages
+}:
+
+buildPythonPackage rec {
+  pname = "show-in-file-manager";
+  version = "1.1.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "FdFuSodbniF7A40C8CnDgAxKatZF4/c8nhB+omurOts=";
+  };
+
+  buildInputs = with python3Packages; [
+    pyxdg
+    packaging
+  ];
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python package to open the system file manager and optionally select files in it.";
+    homepage = "https://github.com/damonlynch/showinfilemanager";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jfrankenau ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30e6f93ed273..cdd151073e05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8994,6 +8994,8 @@ in {
 
   sharkiqpy = callPackage ../development/python-modules/sharkiqpy { };
 
+  show-in-file-manager = callPackage ../development/python-modules/show-in-file-manager { };
+
   sh = callPackage ../development/python-modules/sh { };
 
   shellescape = callPackage ../development/python-modules/shellescape { };
