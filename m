From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.pyobjc-framework-DiscRecording: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:53 +0000
Message-ID: <102306.patch.a8707e8c359c@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/a8707e8c359c036b975c07ed502acb40bae050ce
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-DiscRecording/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-DiscRecording/default.nix b/pkgs/development/python-modules/pyobjc-framework-DiscRecording/default.nix
new file mode 100644
index 000000000000..a08b93d936c7
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-DiscRecording/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-DiscRecording";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1n17cc5dcdvsh2wxsv2ix770v6a3vm1qlmansiwahv8jdmk1hnj4";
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
+    DiscRecording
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
+  pythonImportcheck = [ "pyobjc-framework-DiscRecording" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework DiscRecording on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-DiscRecording/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8af8ce224891..ce0c6b544891 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5448,6 +5448,8 @@ in {
 
   pyobjc-framework-DictionaryServices = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-DictionaryServices { });
 
+  pyobjc-framework-DiscRecording = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-DiscRecording { });
+
   pyobjc-framework-FinderSync = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-FinderSync { });
 
   pyobjc-framework-FSEvents = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-FSEvents { });
