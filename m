From: "Gauvain 'GovanifY' Roussel-Tarbouriech" <gauvain@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.pykickstart: init at 3.34
Date: Sun, 24 Apr 2022 08:21:13 +0000
Message-ID: <170064.patch.c5f462139535@nixpkgs.nixlore.dev>
In-Reply-To: <170064@nixpkgs.nixlore.dev>
References: <170064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170064/commits/c5f462139535207b4a22c9c599cad697add248fa
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pykickstart/default.nix    | 35 +++++++++++++++++++
 .../python-modules/pykickstart/tests.patch    | 10 ++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pykickstart/default.nix
 create mode 100644 pkgs/development/python-modules/pykickstart/tests.patch

diff --git a/pkgs/development/python-modules/pykickstart/default.nix b/pkgs/development/python-modules/pykickstart/default.nix
new file mode 100644
index 000000000000..d42912e85bdf
--- /dev/null
+++ b/pkgs/development/python-modules/pykickstart/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, requests
+, pytestCheckHook
+, polib
+, pocketlint
+, translation-canary
+}:
+
+buildPythonPackage rec {
+  pname = "pykickstart";
+  version = "3.34";
+
+  src = fetchFromGitHub {
+    owner = "pykickstart";
+    repo = "pykickstart";
+    rev = "r${version}";
+    sha256 = "sha256-pWaPRX7UvavmryjGHQJM483gH2mAVyLmyl/9eKbClAo=";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  pythonImportsCheck = [ "pykickstart" ];
+  checkInputs = [ pytestCheckHook polib pocketlint translation-canary ];
+  patches = [ ./tests.patch ];
+
+  meta = with lib; {
+    homepage = "http://fedoraproject.org/wiki/Pykickstart";
+    description = "Read and write Fedora kickstart files";
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.govanify ];
+  };
+
+}
diff --git a/pkgs/development/python-modules/pykickstart/tests.patch b/pkgs/development/python-modules/pykickstart/tests.patch
new file mode 100644
index 000000000000..b244302a6671
--- /dev/null
+++ b/pkgs/development/python-modules/pykickstart/tests.patch
@@ -0,0 +1,10 @@
+--- a/tests/tools/ksvalidator.py
++++ b/tests/tools/ksvalidator.py
+@@ -26,6 +26,7 @@ class No_Parameters_TestCase(TestCase):
+         self.assertNotEqual(retval, 0)
+         self.assertTrue("usage:" in " ".join(messages))
+
++@unittest.skip('broken-path')
+ class Show_Param_Help_TestCase(TestCase):
+     """
+     Help with specified command line options should be printed
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 877e9818824c..81b4072a1e72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7231,6 +7231,8 @@ in {
 
   pykeyatome = callPackage ../development/python-modules/pykeyatome { };
 
+  pykickstart = callPackage ../development/python-modules/pykickstart { };
+
   pykira = callPackage ../development/python-modules/pykira { };
 
   pykka = callPackage ../development/python-modules/pykka { };
