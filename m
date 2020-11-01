From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.pyobjc-framework-LatentSemanticMapping: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:37 +0000
Message-ID: <102306.patch.02aca4798ad8@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/02aca4798ad81a233150ef1c71a4b30da28cf173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-LatentSemanticMapping/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-LatentSemanticMapping/default.nix b/pkgs/development/python-modules/pyobjc-framework-LatentSemanticMapping/default.nix
new file mode 100644
index 000000000000..0f084f54d32a
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-LatentSemanticMapping/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-LatentSemanticMapping";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0pngxdw4laj3lc0yma9jf9q8wfdyhyma9658cifkiha08ni0rlj8";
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
+  pythonImportcheck = [ "pyobjc-framework-LatentSemanticMapping" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework LatentSemanticMapping on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-LatentSemanticMapping/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e86be8dcc91f..fcc1bcd8766f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5490,6 +5490,8 @@ in {
 
   pyobjc-framework-iTunesLibrary = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-iTunesLibrary { });
 
+  pyobjc-framework-LatentSemanticMapping = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-LatentSemanticMapping { });
+
   pyobjc-framework-libdispatch = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-libdispatch { });
 
   pyobjc-framework-LocalAuthentication = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-LocalAuthentication { });
