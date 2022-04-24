From: "Gauvain 'GovanifY' Roussel-Tarbouriech" <gauvain@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pocketlint: init at 0.22
Date: Sun, 24 Apr 2022 08:21:11 +0000
Message-ID: <170064.patch.09909742b242@nixpkgs.nixlore.dev>
In-Reply-To: <170064@nixpkgs.nixlore.dev>
References: <170064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170064/commits/09909742b2422eee89a0c5f494c7676bbcd17f91
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pocketlint/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pocketlint/default.nix

diff --git a/pkgs/development/python-modules/pocketlint/default.nix b/pkgs/development/python-modules/pocketlint/default.nix
new file mode 100644
index 000000000000..432737d87d04
--- /dev/null
+++ b/pkgs/development/python-modules/pocketlint/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, polib
+, pylint
+, isPy3k
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "pocketlint";
+  version = "0.22";
+
+  src = fetchFromGitHub {
+    owner = "rhinstaller";
+    repo = pname;
+    rev = "c510f8c5a668a28eb5d1fc0045363c4805090831";
+    sha256 = "sha256-Ip2b8oaau9csa5y19AwmaB4QohG5IJTmpCPmt9PQpXQ=";
+  };
+
+  propagatedBuildInputs = [ polib pylint ];
+
+  # python3 and pypy are not supported
+  disabled = !isPy3k;
+
+
+  # only one test, which isn't included in setup.py
+  checkPhase = ''
+    ${python.interpreter} tests/pylint/runpylint.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/rhinstaller/pocketlint";
+    description = "Addon modules for checking the validity of Python projects.";
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.govanify ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b38c5873e380..064863ea38e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6285,6 +6285,8 @@ in {
 
   pmsensor = callPackage ../development/python-modules/pmsensor { };
 
+  pocketlint = callPackage ../development/python-modules/pocketlint { };
+
   ppdeep = callPackage ../development/python-modules/ppdeep { };
 
   proxy_tools = callPackage ../development/python-modules/proxy_tools { };
