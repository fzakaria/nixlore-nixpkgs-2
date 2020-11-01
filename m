From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.pyobjc-framework-MediaToolbox: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:58 +0000
Message-ID: <102306.patch.e6f66f84cee6@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/e6f66f84cee683d73c1a3e954f71c02d9f1a5778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-MediaToolbox/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-MediaToolbox/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-MediaToolbox/default.nix b/pkgs/development/python-modules/pyobjc-framework-MediaToolbox/default.nix
new file mode 100644
index 000000000000..764510113f49
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-MediaToolbox/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-MediaToolbox";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ib3rdvaj2i6g38aa7vd6jca9308d4i95q0zjwjznj7q5cq408bl";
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
+    MediaToolbox
+  ]));
+
+  propagatedBuildInputs = [
+    pyobjc-core
+    pyobjc-framework-Cocoa
+  ];
+
+  # clang-7: error: argument unused during compilation: '-fno-strict-overflow'
+  hardeningDisable = [ "strictoverflow" ];
+
+  dontUseSetuptoolsCheck = true;
+  pythonImportcheck = [ "pyobjc-framework-MediaToolbox" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework MediaToolbox on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-MediaToolbox/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e4f576c7743..851d69c02f26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5464,6 +5464,8 @@ in {
 
   pyobjc-framework-MapKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-MapKit { });
 
+  pyobjc-framework-MediaToolbox = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-MediaToolbox { });
+
   pyobjc-framework-Metal = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Metal { });
 
   pyobjc-framework-MetalKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-MetalKit { });
