From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.pyobjc-framework-AddressBook: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:49 +0000
Message-ID: <102306.patch.a69c5effa846@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/a69c5effa84639a7aed1c1239cbc2526f123a953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-AddressBook/default.nix  | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 +++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-AddressBook/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-AddressBook/default.nix b/pkgs/development/python-modules/pyobjc-framework-AddressBook/default.nix
new file mode 100644
index 000000000000..d26321b6f809
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-AddressBook/default.nix
@@ -0,0 +1,62 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-AddressBook";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1w1mx64f8hqz20kwp8jsk80qglzsf3408g9cidkmnin09bf11x6n";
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
+    AddressBook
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
+    # Test removed because it requires network:
+    # an error occurred while attempting to obtain endpoint for listener 'HostCallsAuxiliary': Connection interrupted
+    rm PyObjCTest/test_abpersonview.py
+
+    # Test removed because it likely requires network:
+    # AssertionError: None is not an instance of <objective-c class ABAddressBook at 0x7fff96826300>
+    rm PyObjCTest/test_abaddressbookc.py
+
+    # Set correct SDK version
+    substituteInPlace PyObjCTest/test_abglobals.py \
+      --replace 'def testConstants_10_7_broken(self):' 'def disabled_testConstants_10_7_broken(self):'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework AddressBook on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-AddressBook/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 660d30dfeecc..56c3bb8f795b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5420,6 +5420,14 @@ in {
 
   pyobjc-framework-Accounts = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Accounts { });
 
+  pyobjc-framework-AddressBook = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-AddressBook { });
+
+  pyobjc-framework-AVFoundation = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-AVFoundation { });
+
+  pyobjc-framework-AVKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-AVKit { });
+
+  pyobjc-framework-CalendarStore = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CalendarStore { });
+
   pyobjc-framework-CloudKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CloudKit { });
 
   pyobjc-framework-Cocoa = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Cocoa { });
