From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.pyobjc-framework-CoreAudioKit: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:39 +0000
Message-ID: <102306.patch.a56834176af2@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/a56834176af2697716b87e548c7a26d51276930f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-CoreAudioKit/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-CoreAudioKit/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreAudioKit/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreAudioKit/default.nix
new file mode 100644
index 000000000000..6bec30859da0
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-CoreAudioKit/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-CoreAudio }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-CoreAudioKit";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1msxlyp6nbg0yidjr0jdw20zqgk99l130k2wh9v2dh5lvbjjrwjx";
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
+    CoreAudioKit
+    Foundation
+  ]));
+
+  propagatedBuildInputs = [
+    pyobjc-core
+    pyobjc-framework-CoreAudio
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
+    description = "Wrappers for the framework CoreAudioKit on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-CoreAudioKit/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcc1bcd8766f..263f54db0528 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5442,6 +5442,8 @@ in {
 
   pyobjc-framework-ColorSync = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-ColorSync { });
 
+  pyobjc-framework-CoreAudioKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreAudioKit { });
+
   pyobjc-framework-CoreBluetooth = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreBluetooth { });
 
   pyobjc-framework-CoreData = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreData { });
