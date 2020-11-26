From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] python3Packages.sphinx-togglebutton: init at 0.2.3
Date: Thu, 26 Nov 2020 14:06:05 +0000
Message-ID: <105036.patch.cd4d5fa9106b@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/cd4d5fa9106be97134bdad8367a1b4fbe718e149
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-togglebutton/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-togglebutton/default.nix

diff --git a/pkgs/development/python-modules/sphinx-togglebutton/default.nix b/pkgs/development/python-modules/sphinx-togglebutton/default.nix
new file mode 100644
index 000000000000..222637340979
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-togglebutton/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+, sphinx
+, docutils
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-togglebutton";
+  version = "0.2.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "41cbe2f87459eade8dc5718bb56146e8e113a05fb97459b90472470f0d357b55";
+  };
+
+  propagatedBuildInputs = [
+    setuptools
+    wheel
+    sphinx
+    docutils
+  ];
+
+  meta = with lib; {
+    description = "Toggle page content and collapse admonitions in Sphinx";
+    homepage = https://github.com/executablebooks/sphinx-togglebutton;
+    license = licenses.mit;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8c30200648b5..62ee6afb21e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6850,6 +6850,8 @@ in {
 
   sphfile = callPackage ../development/python-modules/sphfile { };
 
+  sphinx-togglebutton = callPackage ../development/python-modules/sphinx-togglebutton { };
+
   sphinxcontrib-applehelp = callPackage ../development/python-modules/sphinxcontrib-applehelp { };
 
   sphinxcontrib-autoapi = callPackage ../development/python-modules/sphinxcontrib-autoapi { };
