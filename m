From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.pyobjc-framework-iTunesLibrary: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:34 +0000
Message-ID: <102306.patch.8541763b574c@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/8541763b574cd05859a45676177f78a9a3a9779a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-iTunesLibrary/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-iTunesLibrary/default.nix b/pkgs/development/python-modules/pyobjc-framework-iTunesLibrary/default.nix
new file mode 100644
index 000000000000..d510faa85e40
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-iTunesLibrary/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-iTunesLibrary";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1cmg9fb3yzh6xl1q31m2g6rpjw8v312a0f9lzia3jcyd2dh6ypry";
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
+    substituteInPlace PyObjCTest/test_itlibmediaitem.py \
+      --replace 'def testConstants_missing(self):' 'def disabled_testConstants_missing(self):'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework iTunesLibrary on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-iTunesLibrary/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d6a44dd47ebe..c8262ca56648 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5488,6 +5488,8 @@ in {
 
   pyobjc-framework-IOSurface = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-IOSurface { });
 
+  pyobjc-framework-iTunesLibrary = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-iTunesLibrary { });
+
   pyobjc-framework-libdispatch = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-libdispatch { });
 
   pyobjc-framework-LocalAuthentication = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-LocalAuthentication { });
