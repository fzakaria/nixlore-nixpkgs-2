From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pydocstyle: Init at 2.2.0
Date: Mon, 22 Nov 2021 11:33:58 +0000
Message-ID: <146990.patch.bc88e023d4a2@nixpkgs.nixlore.dev>
In-Reply-To: <146990@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990/commits/bc88e023d4a2e9ede19d2ad62bbd1da3de49ff41
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-pydocstyle/default.nix             | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-pydocstyle/default.nix

diff --git a/pkgs/development/python-modules/pytest-pydocstyle/default.nix b/pkgs/development/python-modules/pytest-pydocstyle/default.nix
new file mode 100644
index 000000000000..fa6838b60a9b
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-pydocstyle/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pydocstyle
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-pydocstyle";
+  version = "2.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-Hy2Tc0nP60llxTCgwPJEK0jAMplVjbQ1tlVJcZUQ0ys=";
+  };
+
+  buildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    pydocstyle
+  ];
+
+  meta = with lib; {
+    description = "pytest plugin to run pydocstyle";
+    homepage = "https://github.com/henry0312/pytest-pydocstyle";
+    license = licenses.mit;
+    maintainer = with maintainers; [ turion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6963c11358f..b2a23ffb6315 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8143,6 +8143,8 @@ in {
 
   pytest-ordering = callPackage ../development/python-modules/pytest-ordering { };
 
+  pytest-pydocstyle = callPackage ../development/python-modules/pytest-pydocstyle { };
+
   pytest-pylint = callPackage ../development/python-modules/pytest-pylint { };
 
   pytest-qt = callPackage ../development/python-modules/pytest-qt { };
