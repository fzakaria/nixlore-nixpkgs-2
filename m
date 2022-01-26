From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sphinx_paramlinks: init at 0.5.2
Date: Wed, 26 Jan 2022 23:56:19 +0000
Message-ID: <156923.patch.39b2b064297b@nixpkgs.nixlore.dev>
In-Reply-To: <156923@nixpkgs.nixlore.dev>
References: <156923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156923/commits/39b2b064297b522582ce3153e9d37b8b5a98da75
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-paramlinks/default.nix             | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-paramlinks/default.nix

diff --git a/pkgs/development/python-modules/sphinx-paramlinks/default.nix b/pkgs/development/python-modules/sphinx-paramlinks/default.nix
new file mode 100644
index 000000000000..fa3b2a739400
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-paramlinks/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sphinx
+, readthedocs-sphinx-ext
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-paramlinks";
+  version = "0.5.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-UbPsymbeXAY+lwGes1TuwXplf0JKADV6BO6YHICtW+k=";
+  };
+
+  propagatedBuildInputs = [
+    sphinx
+  ];
+
+  doCheck = false;
+  checkInputs = [
+    readthedocs-sphinx-ext
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Allows param links in Sphinx function/method descriptions to be linkable";
+    homepage = "https://github.com/sqlalchemyorg/sphinx-paramlinks";
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cd3243d1a98..45d968f3f763 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9290,6 +9290,8 @@ in {
 
   sphinx-navtree = callPackage ../development/python-modules/sphinx-navtree { };
 
+  sphinx_paramlinks = callPackage ../development/python-modules/sphinx-paramlinks { };
+
   sphinx_pypi_upload = callPackage ../development/python-modules/sphinx_pypi_upload { };
 
   sphinx_rtd_theme = callPackage ../development/python-modules/sphinx_rtd_theme { };
