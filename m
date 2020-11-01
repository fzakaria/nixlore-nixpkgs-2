From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.pyobjc-framework-QuickLookThumbnailing: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:43 +0000
Message-ID: <102306.patch.b64c005f4e40@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/b64c005f4e40a094760ccfce85cef31750ee8fda
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-QuickLookThumbnailing/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-QuickLookThumbnailing/default.nix b/pkgs/development/python-modules/pyobjc-framework-QuickLookThumbnailing/default.nix
new file mode 100644
index 000000000000..f8897eac2d36
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-QuickLookThumbnailing/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Quartz }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-QuickLookThumbnailing";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "106m2wjb554903kqiizv942fif2palyy1jvjw3xsaaish61ynd1a";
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
+    description = "Wrappers for the framework QuickLookThumbnailing on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-QuickLookThumbnailing/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a025b90f966..bdb9a2569221 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5528,6 +5528,8 @@ in {
 
   pyobjc-framework-Quartz = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Quartz { });
 
+  pyobjc-framework-QuickLookThumbnailing = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-QuickLookThumbnailing { });
+
   pyobjc-framework-SafariServices = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-SafariServices { });
 
   pyobjc-framework-ScreenSaver = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-ScreenSaver { });
