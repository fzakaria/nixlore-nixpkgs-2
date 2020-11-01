From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.pyobjc-framework-SystemExtensions: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:29 +0000
Message-ID: <102306.patch.8e2da72ae66b@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/8e2da72ae66bfb1ea5fa2b16da319d1fdc89db7f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-SystemExtensions/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-SystemExtensions/default.nix b/pkgs/development/python-modules/pyobjc-framework-SystemExtensions/default.nix
new file mode 100644
index 000000000000..0b64cf1184a6
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-SystemExtensions/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-SystemExtensions";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6" ||
+    (stdenv.lib.versionOlder "${darwin.apple_sdk.sdk.version}" "10.13") && throw "${pname}: requires apple_sdk.sdk 10.13";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1zljm24j5wi88xz9rj4hz1iy03cmgzxn4z96rf69nynqszlqcr9q";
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
+    SystemExtensions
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
+    description = "Wrappers for the framework SystemExtensions on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-SystemExtensions/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
