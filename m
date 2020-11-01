From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.pyobjc-framework-ServiceManagement: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:28 +0000
Message-ID: <102306.patch.4f08de644869@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/4f08de64486941e404e3b2655551e9aa748492f8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-ServiceManagement/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-ServiceManagement/default.nix b/pkgs/development/python-modules/pyobjc-framework-ServiceManagement/default.nix
new file mode 100644
index 000000000000..cfec11062c4d
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-ServiceManagement/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-ServiceManagement";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1m7dbv1484vwm21d9233jrzy6widjv90a9b629lyrj1jy42k0j62";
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
+  pythonImportcheck = [ "pyobjc-framework-ServiceManagement" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework ServiceManagement on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-ServiceManagement/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
