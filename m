From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pytlv: init at 0.71
Date: Sun, 13 Aug 2023 10:32:55 +0000
Message-ID: <248897.patch.6d1c5dd1dc19@nixpkgs.nixlore.dev>
In-Reply-To: <248897@nixpkgs.nixlore.dev>
References: <248897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248897/commits/6d1c5dd1dc19b7eaed2b43d8bf2f709daba8e012
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytlv/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytlv/default.nix

diff --git a/pkgs/development/python-modules/pytlv/default.nix b/pkgs/development/python-modules/pytlv/default.nix
new file mode 100644
index 000000000000..d4381f904423
--- /dev/null
+++ b/pkgs/development/python-modules/pytlv/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "pytlv";
+  version = "0.71";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-btxZ0oQzn1ZpwXihHlg6CduLh8nkerLV7SoFyXzJjVY=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "pytlv" ];
+
+  meta = with lib; {
+    description = "TLV (tag length lavue) data parser, especially useful for EMV tags parsing";
+    homepage = "https://github.com/timgabets/pytlv";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ flokli janik ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c67f0a2de262..f623ede70f96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8188,6 +8188,8 @@ self: super: with self; {
 
   pytest-pudb = callPackage ../development/python-modules/pytest-pudb { };
 
+  pytlv = callPackage ../development/python-modules/pytlv { };
+
   python-codon-tables = callPackage ../development/python-modules/python-codon-tables { };
 
   python-creole = callPackage ../development/python-modules/python-creole { };
