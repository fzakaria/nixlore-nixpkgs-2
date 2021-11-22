From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pycodestyle: Init at 2.2.0
Date: Mon, 22 Nov 2021 11:33:59 +0000
Message-ID: <146990.patch.f8cef8ca9128@nixpkgs.nixlore.dev>
In-Reply-To: <146990@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990/commits/f8cef8ca91282a414c2655e9daf74ac105473036
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-pycodestyle/default.nix            | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-pycodestyle/default.nix

diff --git a/pkgs/development/python-modules/pytest-pycodestyle/default.nix b/pkgs/development/python-modules/pytest-pycodestyle/default.nix
new file mode 100644
index 000000000000..bfe15b4cb6ea
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-pycodestyle/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pycodestyle
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-pycodestyle";
+  version = "2.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-bA4qBznDUNTc/+ZouV9j85D86LTme0+yNiCN1tDPZTA=";
+  };
+
+  buildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    pycodestyle
+  ];
+
+  meta = with lib; {
+    description = "pytest plugin to run pycodestyle";
+    homepage = "https://github.com/henry0312/pytest-pycodestyle";
+    license = licenses.mit;
+    maintainer = with maintainers; [ turion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2a23ffb6315..26f500132c8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8145,6 +8145,8 @@ in {
 
   pytest-pydocstyle = callPackage ../development/python-modules/pytest-pydocstyle { };
 
+  pytest-pycodestyle = callPackage ../development/python-modules/pytest-pycodestyle { };
+
   pytest-pylint = callPackage ../development/python-modules/pytest-pylint { };
 
   pytest-qt = callPackage ../development/python-modules/pytest-qt { };
