From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.pyobjc-framework-SearchKit: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:27 +0000
Message-ID: <102306.patch.05ffc7fbe1b7@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/05ffc7fbe1b7d52abd7c18a3e9f0fad4ee64006e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-SearchKit/default.nix    | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-SearchKit/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-SearchKit/default.nix b/pkgs/development/python-modules/pyobjc-framework-SearchKit/default.nix
new file mode 100644
index 000000000000..54be2e303d8f
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-SearchKit/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-CoreServices }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-SearchKit";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1wq7m6hmswlp0k0vwn3f4lb1m2qqi3l1bw3k55qqgzzdlqhfhc18";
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
+    pyobjc-framework-CoreServices
+  ];
+
+  # clang-7: error: argument unused during compilation: '-fno-strict-overflow'
+  hardeningDisable = [ "strictoverflow" ];
+
+  dontUseSetuptoolsCheck = true;
+  pythonImportcheck = [ "pyobjc-framework-SearchKit" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework SearchKit on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-SearchKit/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
