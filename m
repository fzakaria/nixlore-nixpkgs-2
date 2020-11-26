From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] python3Packages.sphinx-thebe: init at 0.0.8
Date: Thu, 26 Nov 2020 14:06:06 +0000
Message-ID: <105036.patch.4e5d32631bc9@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/4e5d32631bc9ed1e72abed029a594a02934af905
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-thebe/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-thebe/default.nix

diff --git a/pkgs/development/python-modules/sphinx-thebe/default.nix b/pkgs/development/python-modules/sphinx-thebe/default.nix
new file mode 100644
index 000000000000..4811d74e2dff
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-thebe/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sphinx
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-thebe";
+  version = "0.0.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "6229caa99e996776ffdc5c658d9dcce09e0c749727e5aa3d280a2bbf3a72068a";
+  };
+
+  # # Package conditions to handle
+  # # might have to sed setup.py and egg.info in patchPhase
+  # # sed -i "s/<package>.../<package>/"
+  # sphinx (>=1.8)
+  # # Extra packages (may not be necessary)
+  # myst-parser[sphinx] ; extra == 'sphinx'
+  # sphinx-book-theme ; extra == 'sphinx'
+  # jupyter-sphinx ; extra == 'sphinx'
+  # sphinx-panels ; extra == 'sphinx'
+  # pytest ; extra == 'testing'
+  # pytest-regressions ; extra == 'testing'
+  # beautifulsoup4 ; extra == 'testing'
+  propagatedBuildInputs = [
+    sphinx
+  ];
+
+  meta = with lib; {
+    description = "Integrate interactive code blocks into your documentation with Thebe and Binder";
+    homepage = https://github.com/executablebooks/sphinx-thebe;
+    license = licenses.mit;
+    # maintainers = [ maintainers. ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62ee6afb21e3..e1b7196f5efd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6850,6 +6850,8 @@ in {
 
   sphfile = callPackage ../development/python-modules/sphfile { };
 
+  sphinx-thebe = callPackage ../development/python-modules/sphinx-thebe { };
+
   sphinx-togglebutton = callPackage ../development/python-modules/sphinx-togglebutton { };
 
   sphinxcontrib-applehelp = callPackage ../development/python-modules/sphinxcontrib-applehelp { };
