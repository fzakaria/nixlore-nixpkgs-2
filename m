From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.pyobjc-framework-Network: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:41 +0000
Message-ID: <102306.patch.8e88a43eb911@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/8e88a43eb911a3f9cf8be6175fde511e832186fd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-Network/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-Network/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-Network/default.nix b/pkgs/development/python-modules/pyobjc-framework-Network/default.nix
new file mode 100644
index 000000000000..287207d5a2b3
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-Network/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-Network";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6" ||
+    (stdenv.lib.versionOlder "${darwin.apple_sdk.sdk.version}" "10.13") && throw "${pname}: requires apple_sdk.sdk 10.13";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1dhp35i4cw7c85dxh2i87m26p5ps8lbkmj14ba9yv4sjsmhxdvli";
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
+    Network
+  ]));
+
+  propagatedBuildInputs = [
+    pyobjc-core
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
+    description = "Wrappers for the framework Network on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-Network/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0875c56d1d61..9f29de8ade25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5510,6 +5510,8 @@ in {
 
   pyobjc-framework-NetFS = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-NetFS { });
 
+  pyobjc-framework-Network = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Network { });
+
   pyobjc-framework-NetworkExtension = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-NetworkExtension { });
 
   pyobjc-framework-NotificationCenter = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-NotificationCenter { });
