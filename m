From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.pyobjc-framework-AVKit: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:52 +0000
Message-ID: <102306.patch.5ea63c942e0d@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/5ea63c942e0db71f7370c4ab0a35fa9d16b39a04
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-AVKit/default.nix        | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-AVKit/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-AVKit/default.nix b/pkgs/development/python-modules/pyobjc-framework-AVKit/default.nix
new file mode 100644
index 000000000000..d3dd3c4581cc
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-AVKit/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Quartz }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-AVKit";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08m15160fb42anrjfifzgvs0ji4fmzq9fxgn5bifyl4szlkbd59h";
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
+    AVKit
+    Foundation
+  ]));
+
+  propagatedBuildInputs = [
+    pyobjc-core
+    pyobjc-framework-Quartz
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
+    description = "Wrappers for the framework AVKit on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-AVKit/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc74db60da88..8af8ce224891 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5420,6 +5420,8 @@ in {
 
   pyobjc-framework-Accounts = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Accounts { });
 
+  pyobjc-framework-AVKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-AVKit { });
+
   pyobjc-framework-AddressBook = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-AddressBook { });
 
   pyobjc-framework-AVFoundation = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-AVFoundation { });
