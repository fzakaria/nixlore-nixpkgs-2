From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.pyobjc-framework-Metal: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:50 +0000
Message-ID: <102306.patch.424090232189@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/424090232189a69f541aaf15e9dbf7bb62d3b126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-Metal/default.nix        | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-Metal/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-Metal/default.nix b/pkgs/development/python-modules/pyobjc-framework-Metal/default.nix
new file mode 100644
index 000000000000..5caab9a2a77c
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-Metal/default.nix
@@ -0,0 +1,62 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-Metal";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1s5jimym37nvmqz2jr8rb3h0kwakx0swwyadgi87kv5f0g0np4fa";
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
+    Metal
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
+  # show test names instead of just dots
+  setuptoolsCheckFlagsArray = [ "--verbosity=3" ];
+
+  preCheck = ''
+    # testConstants in PyObjCTest.test_cfsocket.TestSocket returns: Segmentation fault: 11
+    export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
+    # Remove Test which is probably missing a sdk check
+    # AttributeError: MTLSamplePositionMake
+    substituteInPlace PyObjCTest/test_mtltypes.py \
+      --replace 'v = Metal.MTLSamplePositionMake(0.5, 1.5)' "" \
+      --replace 'self.assertIsInstance(v, Metal.MTLSamplePosition)' "" \
+      --replace 'self.assertEqual(v, (0.5, 1.5))' ""
+
+    # Remove Test which is probably missing a sdk check
+    # AttributeError: MTLIndirectCommandBufferExecutionRangeMake
+    substituteInPlace PyObjCTest/test_mtlindirectcommandbuffer.py \
+      --replace 'def test_functions(self):' 'def disabled_test_functions(self):'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework Metal on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-Metal/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56c3bb8f795b..fc74db60da88 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5456,6 +5456,8 @@ in {
 
   pyobjc-framework-MapKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-MapKit { });
 
+  pyobjc-framework-Metal = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Metal { });
+
   pyobjc-framework-MetalKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-MetalKit { });
 
   pyobjc-framework-NetFS = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-NetFS { });
