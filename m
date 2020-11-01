From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.pyobjc-framework-CoreServices: init at 6.2.2
Date: Sun, 01 Nov 2020 01:35:22 +0000
Message-ID: <102306.patch.ece942213beb@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/ece942213beb740cead32be0b0ca6eb885b7ebe3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyobjc-framework-CoreServices/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 30 +++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-CoreServices/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreServices/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreServices/default.nix
new file mode 100644
index 000000000000..87dcb6f91210
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-CoreServices/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-FSEvents }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-CoreServices";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1s2sw69zk61wfmwqkmd74agzp3j92gn0fsl5h2i8a4slm5pi1hq0";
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
+    pyobjc-framework-FSEvents
+  ];
+
+  # clang-7: error: argument unused during compilation: '-fno-strict-overflow'
+  hardeningDisable = [ "strictoverflow" ];
+
+  dontUseSetuptoolsCheck = true;
+  pythonImportcheck = [ "pyobjc-framework-CoreServices" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework CoreServices on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-CoreServices/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d14bef93b757..6c9c039dc902 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5422,6 +5422,36 @@ in {
 
   pyobjc-framework-Collaboration = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Collaboration { });
 
+  pyobjc-framework-ColorSync = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-ColorSync { });
+
+  pyobjc-framework-CoreMedia = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreMedia { });
+
+  pyobjc-framework-CoreServices = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-CoreServices { });
+
+  pyobjc-framework-FinderSync = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-FinderSync { });
+
+  pyobjc-framework-FSEvents = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-FSEvents { });
+
+  pyobjc-framework-GameKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-GameKit { });
+
+  pyobjc-framework-MetalKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-MetalKit { });
+
+  pyobjc-framework-NetFS = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-NetFS { });
+
+  pyobjc-framework-SearchKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-SearchKit { });
+
+  pyobjc-framework-ServiceManagement = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-ServiceManagement { });
+
+  pyobjc-framework-SyncServices = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-SyncServices { });
+
+  pyobjc-framework-SystemExtensions = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-SystemExtensions { });
+
+  pyobjc-framework-Quartz = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Quartz { });
+
+  pyobjc-framework-VideoToolbox = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-VideoToolbox { });
+
+  pyobjc-framework-WebKit = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-WebKit { });
+
   pyocr = callPackage ../development/python-modules/pyocr {
     tesseract = pkgs.tesseract4;
   };
