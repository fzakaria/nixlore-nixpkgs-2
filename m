From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python.pkgs.setuptools-pep8: init at 0.9.0
Date: Fri, 25 Sep 2020 15:43:58 +0000
Message-ID: <98767.patch.a07fd55968ef@nixpkgs.nixlore.dev>
In-Reply-To: <98767@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767/commits/a07fd55968ef36fd71090d1dbc6e2b7bea8ae21a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setuptools-pep8/default.nix               | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/setuptools-pep8/default.nix

diff --git a/pkgs/development/python-modules/setuptools-pep8/default.nix b/pkgs/development/python-modules/setuptools-pep8/default.nix
new file mode 100644
index 000000000000..b8387aaa6a90
--- /dev/null
+++ b/pkgs/development/python-modules/setuptools-pep8/default.nix
@@ -0,0 +1,27 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pep8
+}:
+
+buildPythonPackage rec {
+  pname = "setuptools-pep8";
+  version = "0.9.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "03084wkc6i5i3w2ldpr7mgkdc029p74n0wnskcj2jmq1jiscs87n";
+  };
+
+  propagatedBuildInputs = [
+    pep8
+  ];
+
+  meta = with stdenv.lib; {
+    description = "This package exposes the pep8 style guide checker as a sub-command of setup.py";
+    homepage = "https://pypi.python.org/pypi/setuptools-pep8";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ doronbehar ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37f80f00f00b..53a0fc8797b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6424,6 +6424,8 @@ in {
 
   setuptools_scm = callPackage ../development/python-modules/setuptools_scm { };
 
+  setuptools-pep8 = callPackage ../development/python-modules/setuptools-pep8 { };
+
   setuptools-scm-git-archive = callPackage ../development/python-modules/setuptools-scm-git-archive { };
 
   setuptoolsTrial = callPackage ../development/python-modules/setuptoolstrial { };
