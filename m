From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.pyobjc-framework-PhotosUI: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:35 +0000
Message-ID: <102306.patch.1956740cafcf@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/1956740cafcfed5200663c88de0d2aa4a8035970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-PhotosUI/default.nix     | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-PhotosUI/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-PhotosUI/default.nix b/pkgs/development/python-modules/pyobjc-framework-PhotosUI/default.nix
new file mode 100644
index 000000000000..2a925d259f24
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-PhotosUI/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Cocoa }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-PhotosUI";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1whiz7nb16dvwm0h78phzavp0d16ny279ig1ivfkg3xs1jbwsab1";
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
+    PhotosUI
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
+  pythonImportcheck = [ "pyobjc-framework-PhotosUI" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework PhotosUI on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-PhotosUI/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c8262ca56648..e86be8dcc91f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5514,6 +5514,8 @@ in {
 
   pyobjc-framework-Photos = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Photos { });
 
+  pyobjc-framework-PhotosUI = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-PhotosUI { });
+
   pyobjc-framework-Quartz = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Quartz { });
 
   pyobjc-framework-SafariServices = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-SafariServices { });
