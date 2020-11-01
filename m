From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.pyobjc-framework-GameController: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:26 +0000
Message-ID: <102306.patch.6222cb6d6c37@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/6222cb6d6c378c5e3998dca5d2f92a5c781c403f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-GameController/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-GameController/default.nix b/pkgs/development/python-modules/pyobjc-framework-GameController/default.nix
new file mode 100644
index 000000000000..5e55dc6f29b1
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-GameController/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-GameController";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "13h4rvjznx7f0zx0n94sy9g66bcshhdqhggc3j3kfd6601p3b5kd";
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
+  dontUseSetuptoolsCheck = true;
+  pythonImportcheck = [ "pyobjc-framework-GameController" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework GameController on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-GameController/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1a680bf3de8d..5b3dcb7da75c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5474,6 +5474,8 @@ in {
 
   pyobjc-framework-GameCenter = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-GameCenter { });
 
+  pyobjc-framework-GameController = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-GameController { });
+
   pyobjc-framework-GameKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-GameKit { });
 
   pyobjc-framework-ImageCaptureCore = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-ImageCaptureCore { });
