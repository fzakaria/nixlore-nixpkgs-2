From: "EuAndreh" <eu@euandre.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sphinx-intl: init at 2.0.1
Date: Sun, 04 Oct 2020 11:48:19 +0000
Message-ID: <99544.patch.20d63ebea91e@nixpkgs.nixlore.dev>
In-Reply-To: <99544@nixpkgs.nixlore.dev>
References: <99544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99544/commits/20d63ebea91e81425d9baca7f18349c3c24acf56
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-intl/default.nix    | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-intl/default.nix

diff --git a/pkgs/development/python-modules/sphinx-intl/default.nix b/pkgs/development/python-modules/sphinx-intl/default.nix
new file mode 100644
index 000000000000..cb3791045f34
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-intl/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, Babel
+, click
+, sphinx
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-intl";
+  version = "2.0.1";
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1d1q0sanjp4nkfvhsxi75zf3xjyyi8nzxvl3v7l0jy9ld70nwnmj";
+  };
+
+  propagatedBuildInputs = [ Babel click sphinx ];
+
+  # package does not contain any tests
+  doChecks = false;
+
+  meta = with stdenv.lib; {
+    description = "Translation support for Sphinx";
+    homepage = "https://github.com/sphinx-doc/sphinx-intl";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ euandreh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77a89bbad4bb..c93fd5fab896 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6885,6 +6885,8 @@ in {
 
   sphinx-argparse = callPackage ../development/python-modules/sphinx-argparse { };
 
+  sphinx-intl = callPackage ../development/python-modules/sphinx-intl { };
+
   sphinx-jinja = callPackage ../development/python-modules/sphinx-jinja { };
 
   sphinx-navtree = callPackage ../development/python-modules/sphinx-navtree { };
