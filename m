From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.wheel: 0.34.1 -> 0.35
Date: Tue, 13 Oct 2020 07:24:54 +0000
Message-ID: <100389.patch.e6886e50d016@nixpkgs.nixlore.dev>
In-Reply-To: <100389@nixpkgs.nixlore.dev>
References: <100389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100389/commits/e6886e50d016693efef04a0a37b9a9626e41c882
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/wheel/0.35.nix | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 +-
 2 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/wheel/0.35.nix

diff --git a/pkgs/development/python-modules/wheel/0.35.nix b/pkgs/development/python-modules/wheel/0.35.nix
new file mode 100644
index 000000000000..8e591bed6f47
--- /dev/null
+++ b/pkgs/development/python-modules/wheel/0.35.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, bootstrapped-pip
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "wheel";
+  version = "0.35.1";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "pypa";
+    repo = pname;
+    rev = version;
+    sha256 = "1gq405z8bfbxpia1rw7z5z6v4mfvp2c9qi39r0s958nrirmvsbxr";
+    name = "${pname}-${version}-source";
+  };
+
+  nativeBuildInputs = [
+    bootstrapped-pip
+    setuptools
+  ];
+
+  # No tests in archive
+  doCheck = false;
+  pythonImportsCheck = [ "wheel" ];
+
+  # We add this flag to ignore the copy installed by bootstrapped-pip
+  pipInstallFlags = [ "--ignore-installed" ];
+
+  meta = with lib; {
+    homepage = "https://bitbucket.org/pypa/wheel/";
+    description = "A built-package format for Python";
+    longDescription = ''
+      This library is the reference implementation of the Python wheel packaging standard,
+      as defined in PEP 427.
+
+      It has two different roles:
+
+      - A setuptools extension for building wheels that provides the bdist_wheel setuptools command
+      - A command line tool for working with wheel files
+
+      It should be noted that wheel is not intended to be used as a library,
+      and as such there is no stable, public API.
+    '';
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ siriobalmelli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4a7d8371423..94e113887887 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7528,7 +7528,10 @@ in {
 
   wget = callPackage ../development/python-modules/wget { };
 
-  wheel = callPackage ../development/python-modules/wheel { };
+  wheel = if isPy310 then
+      callPackage ../development/python-modules/wheel/0.35.nix { }
+    else
+      callPackage ../development/python-modules/wheel { };
 
   whichcraft = callPackage ../development/python-modules/whichcraft { };
 
