From: "Septem9er" <develop@septem9er.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Init: pyinstaller-hooks-contrib at 2023.1
Date: Wed, 05 Apr 2023 20:01:33 +0000
Message-ID: <224865.patch.ace5513a0e14@nixpkgs.nixlore.dev>
In-Reply-To: <224865@nixpkgs.nixlore.dev>
References: <224865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224865/commits/ace5513a0e1409019763b044f794f685dd120058
X-GitHub-Login: septem9er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyinstaller-hooks-contrib/default.nix     | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix

diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
new file mode 100644
index 000000000000..6bf9f6fa3bbc
--- /dev/null
+++ b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pyinstaller-hooks-contrib";
+  version = "2023.1";
+
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "ab56c192e7cd4472ff6b840cda4fc42bceccc7fb4234f064fc834a3248c0afdd";
+  };
+
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "PyInstaller community hooks";
+    longDescription = ''
+    A "hook" file extends PyInstaller to adapt it to the special needs and methods used by a Python package.
+    The word "hook" is used for two kinds of files. A runtime hook helps the bootloader to launch an app,
+    setting up the environment. A package hook (there are several types of those) tells PyInstaller
+    what to include in the final app - such as the data files and (hidden) imports mentioned above.
+    This repository is a collection of hooks for many packages, and allows PyInstaller to work with these packages seamlessly.
+    '';
+    homepage = "https://github.com/pyinstaller/pyinstaller-hooks-contrib";
+    downloadPage = "https://pypi.org/project/pyinstaller-hooks-contrib";
+    license = with licenses; [ gpl2Plus asl20 ];
+    maintainers = with maintainers; [ septem9er ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea6f4d83086f..a4a6477ff971 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8372,6 +8372,8 @@ self: super: with self; {
 
   pyinputevent = callPackage ../development/python-modules/pyinputevent { };
 
+  pyinstaller-hooks-contrib = callPackage ../development/python-modules/pyinstaller-hooks-contrib { };
+
   pyinsteon = callPackage ../development/python-modules/pyinsteon { };
 
   pyinstrument = callPackage ../development/python-modules/pyinstrument { };
