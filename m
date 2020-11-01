From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.pyobjc-framework-GameKit: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:24 +0000
Message-ID: <102306.patch.083bfc5932d1@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/083bfc5932d1b2f589b725d97dbab7fa9b281192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-GameKit/default.nix      | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-GameKit/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-GameKit/default.nix b/pkgs/development/python-modules/pyobjc-framework-GameKit/default.nix
new file mode 100644
index 000000000000..ceb6b353c8e1
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-GameKit/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Quartz }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-GameKit";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "14yxazlblmg44b1faicg7his7lg74rbdnh4iydn0f0xqlma8v70x";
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
+    GameKit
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
+  dontUseSetuptoolsCheck = true;
+  pythonImportcheck = [ "pyobjc-framework-GameKit" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework GameKit on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-GameKit/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
