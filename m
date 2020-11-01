From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.pyobjc-framework-CoreMediaIO: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:17 +0000
Message-ID: <102306.patch.8452e925f75a@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/8452e925f75a86d61d31e595a01d2984d6ae2cb1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-CoreMediaIO/default.nix  | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-CoreMediaIO/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreMediaIO/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreMediaIO/default.nix
new file mode 100644
index 000000000000..0b0061530e78
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-CoreMediaIO/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-CoreMediaIO";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1pzrvr6a06rz4jfh405q64326y1gw9wwhdin47xf6zhy21nnlr9f";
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
+    CoreMediaIO
+    Foundation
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
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework CoreMediaIO on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-CoreMediaIO/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e888c1f9d714..66e174d684f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5448,6 +5448,8 @@ in {
 
   pyobjc-framework-CoreMedia = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreMedia { });
 
+  pyobjc-framework-CoreMediaIO = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreMediaIO { });
+
   pyobjc-framework-CoreServices = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreServices { });
 
   pyobjc-framework-CoreText = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreText { });
