From: "Akiyoshi Suda" <aki.suda@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fpdf2: init at 2.6.0
Date: Wed, 21 Dec 2022 13:01:03 +0000
Message-ID: <207098.patch.55dc3ccf885b@nixpkgs.nixlore.dev>
In-Reply-To: <207098@nixpkgs.nixlore.dev>
References: <207098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207098/commits/55dc3ccf885be875dfacda36a34cee91a619dc46
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fpdf2/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/fpdf2/default.nix

diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
new file mode 100644
index 000000000000..c4de9f1ce95a
--- /dev/null
+++ b/pkgs/development/python-modules/fpdf2/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, defusedxml
+, pillow
+, fonttools
+}:
+
+buildPythonPackage rec {
+  pname = "fpdf2";
+  version = "2.6.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-O7GfowpbHXb9FHCkdGTeXgqkzBynKWE/3RB2gXrv/kM=";
+  };
+
+  propagatedBuildInputs = [ defusedxml pillow fonttools ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "fpdf" ];
+
+  meta = with lib; {
+    description = "PDF creation library for Python";
+    license = licenses.lgpl3Plus;
+    homepage = "https://pyfpdf.github.io/fpdf2/";
+    maintainers = with maintainers; [ carpinchomug ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 405b9de1c9db..58b3f544d676 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3527,6 +3527,8 @@ self: super: with self; {
 
   fpdf = callPackage ../development/python-modules/fpdf { };
 
+  fpdf2 = callPackage ../development/python-modules/fpdf2 { };
+
   fpylll = callPackage ../development/python-modules/fpylll { };
 
   fpyutils = callPackage ../development/python-modules/fpyutils { };
