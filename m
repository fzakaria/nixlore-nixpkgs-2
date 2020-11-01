From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.pyobjc-core: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:11 +0000
Message-ID: <102306.patch.724098e7691b@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/724098e7691bf3d917a7313cf4e0eaf25963a5b5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyobjc-core/default.nix    | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-core/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
new file mode 100644
index 000000000000..31df25e7cf4b
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-core/default.nix
@@ -0,0 +1,71 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, cffi, setuptools }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-core";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0z42b8nrgfa2wfxds5pwc0j8iysjkqi7i2xj33fxlf940idb3rrq";
+  };
+
+  patchPhase = ''
+    # Hard code correct SDK version
+    substituteInPlace setup.py \
+      --replace 'get_sdk_level(self.sdk_root)' '"${darwin.apple_sdk.sdk.version}"'
+
+    # Hard code OS version
+    # This needs to be done here or pyobjc-frameworks-* don't get the change
+    substituteInPlace Lib/PyObjCTools/TestSupport.py \
+      --replace 'return ".".join(v.split("."))' 'return "${darwin.apple_sdk.sdk.version}"'
+  '';
+
+  buildInputs = [
+    cffi
+  ] ++ (with darwin.apple_sdk.frameworks;[
+    Carbon
+    Cocoa
+    CoreFoundation
+  ]);
+
+  propagatedBuildInputs = with darwin;[
+    objc4
+  ] ++ [
+    # required for namespaced import of PyObjCTools.TestSupport from pyobjc-framework-*
+    setuptools
+  ];
+
+  hardeningDisable = [ "strictoverflow" ];
+
+  preCheck = ''
+    # Test removed because ~ does not expand to /homeless-shelter
+    rm PyObjCTest/test_bundleFunctions.py
+
+    # xcrun is not available and nix paths do not match the hardcoded paths
+    # https://github.com/ronaldoussoren/pyobjc/blob/efecb479c3cf32ec1d36abfb9b7d7c8cfd4ede6d/pyobjc-core/PyObjCTest/test_dyld.py#L207
+    substituteInPlace PyObjCTest/test_dyld.py \
+      --replace 'p = subprocess.check_output(["xcrun", "--show-sdk-path"]).strip()' 'return True'
+
+    # Tests in PyObjCTest/test_bridgesupport.py return "unexpected success" for CoreAudio.bridgesupport and MetalPerformanceShaders
+    # removing them from BROKEN_FRAMEWORKS does no work and leads to:
+    #   objc.internal_error: Invalid array definition in type signature: [
+    rm PyObjCTest/test_bridgesupport.py
+
+    substituteInPlace PyObjCTest/test_testsupport.py \
+      --replace '".".join(platform.mac_ver()[0].split("."))' '"${darwin.apple_sdk.sdk.version}"'
+  '';
+
+  # show test names instead of just dots
+  setuptoolsCheckFlagsArray = [ "--verbosity=3" ];
+
+  meta = with stdenv.lib;
+    {
+      description = "Python<->ObjC Interoperability Module";
+      homepage = "https://pythonhosted.org/pyobjc-core/";
+      license = licenses.mit;
+      maintainers = with maintainers; [ SuperSandro2000 ];
+      platforms = platforms.darwin;
+    };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 440b53aaf2a4..8893f31240f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5416,6 +5416,8 @@ in {
   else
     throw "pyobjc can only be built on Mac OS";
 
+  pyobjc-core = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-core { });
+
   pyocr = callPackage ../development/python-modules/pyocr {
     tesseract = pkgs.tesseract4;
   };
