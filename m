From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.pyobjc-framework-SecurityInterface: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:22 +0000
Message-ID: <102306.patch.bdf88ae67cfb@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/bdf88ae67cfb13e71413ef4d42ed15b82efe1533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-SecurityInterface/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-SecurityInterface/default.nix b/pkgs/development/python-modules/pyobjc-framework-SecurityInterface/default.nix
new file mode 100644
index 000000000000..bd539823bf80
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-SecurityInterface/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa, pyobjc-framework-Security }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-SecurityInterface";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "05lfvd1y8m2q95clx06w61nd7392s8ri00myx446kjgdkiw7kqzm";
+  };
+  
+  postPatch = ''
+    # Hard code correct SDK version
+    substituteInPlace pyobjc_setup.py \
+      --replace 'os.path.basename(data)[6:-4]' '"${darwin.apple_sdk.sdk.version}"'
+  '';
+
+  buildInputs = [
+  ] ++ (with darwin; [
+  ] ++ (with apple_sdk.frameworks;[
+    Foundation
+    SecurityInterface
+  ]));
+
+  propagatedBuildInputs = [
+    pyobjc-core
+    pyobjc-framework-Cocoa
+    pyobjc-framework-Security
+  ];
+
+  # clang-7: error: argument unused during compilation: '-fno-strict-overflow'
+  hardeningDisable = [ "strictoverflow" ];
+
+  dontUseSetuptoolsCheck = true;
+  pythonImportcheck = [ "pyobjc-framework-SecurityInterface" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework SecurityInterface on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-SecurityInterface/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 126edbd7769f..1673fdd58eda 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5508,6 +5508,8 @@ in {
 
   pyobjc-framework-SecurityFoundation = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-SecurityFoundation { });
 
+  pyobjc-framework-SecurityInterface = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-SecurityInterface { });
+
   pyobjc-framework-ServiceManagement = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-ServiceManagement { });
 
   pyobjc-framework-Speech = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Speech { });
