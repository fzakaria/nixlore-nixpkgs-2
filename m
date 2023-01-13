From: "Markus Schneider" <mschneider@linkdot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pyarmor: init at version 7.7.4
Date: Fri, 13 Jan 2023 09:00:16 +0000
Message-ID: <210501.patch.6e90cf3f1cad@nixpkgs.nixlore.dev>
In-Reply-To: <210501@nixpkgs.nixlore.dev>
References: <210501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210501/commits/6e90cf3f1cad4463e6204fe9b49d6fc245bb403f
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyarmor/default.nix        | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyarmor/default.nix

diff --git a/pkgs/development/python-modules/pyarmor/default.nix b/pkgs/development/python-modules/pyarmor/default.nix
new file mode 100644
index 000000000000..732a295ea9bd
--- /dev/null
+++ b/pkgs/development/python-modules/pyarmor/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pyarmor";
+  version = "7.7.4";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    sha256 = "sha256-4p4rBWg5Ge5ypirbYC4h/A+TPwHVeq3m1+mNm3VjsIg=";
+  };
+
+  # No tests in archive
+  doCheck = false;
+  pythonImportsCheck = [ "pyarmor" ];
+
+  meta = with lib; {
+    description = "A command line tool used to obfuscate python scripts, bind obfuscated scripts to fixed machine or expire obfuscated scripts.";
+    homepage = "http://pyarmor.dashingsoft.com";
+    license = licenses.unfreeRedistributable;
+    maintainers = [ maintainers.mschneider ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de54351e3816..d370af2aa2e2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7596,6 +7596,8 @@ self: super: with self; {
 
   pyarlo = callPackage ../development/python-modules/pyarlo { };
 
+  pyarmor = callPackage ../development/python-modules/pyarmor { };
+
   pyarr = callPackage ../development/python-modules/pyarr { };
 
   pyarrow = callPackage ../development/python-modules/pyarrow {
