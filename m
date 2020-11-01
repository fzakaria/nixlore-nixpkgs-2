From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.pyobjc-framework-FSEvents: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:23 +0000
Message-ID: <102306.patch.34348d5595b8@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/34348d5595b8d62311e499961ad4075be8708803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-FSEvents/default.nix     | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-FSEvents/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-FSEvents/default.nix b/pkgs/development/python-modules/pyobjc-framework-FSEvents/default.nix
new file mode 100644
index 000000000000..7fc4add21b62
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-FSEvents/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-FSEvents";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1dzjb3rcyk6fl0ypwbs259xw1ihyi6d22jzwczf57jhvissdyb4f";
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
+  pythonImportcheck = [ "pyobjc-framework-FSEvents" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework FSEvents on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-FSEvents/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
