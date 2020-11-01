From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.pyobjc-framework-MetalKit: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:25 +0000
Message-ID: <102306.patch.347ad819b530@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/347ad819b53010977cb448841fc2d3722841dc6d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-MetalKit/default.nix     | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-MetalKit/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-MetalKit/default.nix b/pkgs/development/python-modules/pyobjc-framework-MetalKit/default.nix
new file mode 100644
index 000000000000..77f75a026d0b
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-MetalKit/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa, pyobjc-framework-Metal }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-MetalKit";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ahj0d7q5pcbp83s35zpp2lym5p6mb03ah67kbgqvpv1kzjc4pw2";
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
+    MetalKit
+  ]));
+
+  propagatedBuildInputs = [
+    pyobjc-core
+    pyobjc-framework-Cocoa
+    pyobjc-framework-Metal
+  ];
+
+  # clang-7: error: argument unused during compilation: '-fno-strict-overflow'
+  hardeningDisable = [ "strictoverflow" ];
+
+  dontUseSetuptoolsCheck = true;
+  pythonImportcheck = [ "pyobjc-framework-MetalKit" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework MetalKit on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-MetalKit/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
