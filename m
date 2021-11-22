From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python2Packages.pycodestyle: reinit at 2.7.0
Date: Mon, 22 Nov 2021 22:03:55 +0000
Message-ID: <147055.patch.29e97be5f63f@nixpkgs.nixlore.dev>
In-Reply-To: <147055@nixpkgs.nixlore.dev>
References: <147055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147055/commits/29e97be5f63fff328bce26db1280b5b0596e18dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycodestyle/2.7.nix        | 34 +++++++++++++++++++
 pkgs/top-level/python2-packages.nix           |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycodestyle/2.7.nix

diff --git a/pkgs/development/python-modules/pycodestyle/2.7.nix b/pkgs/development/python-modules/pycodestyle/2.7.nix
new file mode 100644
index 000000000000..0e92196f7453
--- /dev/null
+++ b/pkgs/development/python-modules/pycodestyle/2.7.nix
@@ -0,0 +1,34 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "pycodestyle";
+  version = "2.7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c389c1d06bf7904078ca03399a4816f974a1d590090fecea0c63ec26ebaf1cef";
+  };
+
+  dontUseSetuptoolsCheck = true;
+
+  # https://github.com/PyCQA/pycodestyle/blob/2.5.0/tox.ini#L14
+  checkPhase = ''
+    ${python.interpreter} pycodestyle.py --max-doc-length=72 --testsuite testsuite
+    ${python.interpreter} pycodestyle.py --statistics pycodestyle.py
+    ${python.interpreter} pycodestyle.py --max-doc-length=72 --doctest
+    ${python.interpreter} -m unittest discover testsuite -vv
+  '';
+
+  meta = with lib; {
+    description = "Python style guide checker (formerly called pep8)";
+    homepage = "https://pycodestyle.readthedocs.io";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      kamadorueda
+    ];
+  };
+}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 125780970ee9..140bb68f68cd 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -436,6 +436,8 @@ with self; with super; {
 
   pycassa = callPackage ../development/python-modules/pycassa { };
 
+  pycodestyle = callPackage ../development/python-modules/pycodestyle/2.7.nix { };
+
   pycryptopp = callPackage ../development/python-modules/pycryptopp { };
 
   pycurl2 = callPackage ../development/python-modules/pycurl2 { };
