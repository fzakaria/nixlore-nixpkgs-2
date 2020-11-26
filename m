From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] python3Packages.myst-parser: init at 0.12.10
Date: Thu, 26 Nov 2020 14:06:11 +0000
Message-ID: <105036.patch.8e5b33c5338f@nixpkgs.nixlore.dev>
In-Reply-To: <105036@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036/commits/8e5b33c5338fd1316ed84138aa963f259e53e1d0
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/myst-parser/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/myst-parser/default.nix

diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
new file mode 100644
index 000000000000..82c414257877
--- /dev/null
+++ b/pkgs/development/python-modules/myst-parser/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, markdown-it-py
+, pyyaml
+, docutils
+, sphinx
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "myst-parser";
+  version = "0.12.10";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "4612c46196e0344bb7e49dbc3deb288f9b9a88fcf6e9f210f7f3ea5bc9899bfc";
+  };
+
+  propagatedBuildInputs = [
+    markdown-it-py
+    pyyaml
+    docutils
+    sphinx
+  ];
+
+  meta = with lib; {
+    description = "An extended commonmark compliant parser, with bridges to docutils & sphinx";
+    homepage = https://github.com/executablebooks/MyST-Parser;
+    license = licenses.mit;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2dba4fdd8f6b..c9e07ccf3368 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3994,6 +3994,8 @@ in {
 
   mysql-connector = callPackage ../development/python-modules/mysql-connector { };
 
+  myst-parser = callPackage ../development/python-modules/myst-parser { };
+
   nagiosplugin = callPackage ../development/python-modules/nagiosplugin { };
 
   namebench = callPackage ../development/python-modules/namebench { };
