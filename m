From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.pyobjc-framework-SecurityFoundation: init at 6.2.2
Date: Sun, 01 Nov 2020 01:36:00 +0000
Message-ID: <102306.patch.f05edbb0a6f0@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/f05edbb0a6f0ddea107ab58d3cd2d4dafed83f0e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyobjc-framework-SecurityFoundation/default.nix

diff --git a/pkgs/development/python-modules/pyobjc-framework-SecurityFoundation/default.nix b/pkgs/development/python-modules/pyobjc-framework-SecurityFoundation/default.nix
new file mode 100644
index 000000000000..7a8573ff08cb
--- /dev/null
+++ b/pkgs/development/python-modules/pyobjc-framework-SecurityFoundation/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, buildPythonPackage, pythonOlder, fetchPypi, darwin, python,
+pyobjc-core, pyobjc-framework-Security }:
+
+buildPythonPackage rec {
+  pname = "pyobjc-framework-SecurityFoundation";
+  version = "6.2.2";
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "18vs8b4c7hwwqizr8ys1daknnhjfskkjs9x7qyl5dmsil068yanx";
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
+    pyobjc-framework-Security
+  ];
+
+  # clang-7: error: argument unused during compilation: '-fno-strict-overflow'
+  hardeningDisable = [ "strictoverflow" ];
+
+  dontUseSetuptoolsCheck = true;
+  pythonImportcheck = [ "pyobjc-framework-SecurityFoundation" ];
+
+  meta = with stdenv.lib; {
+    description = "Wrappers for the framework SecurityFoundation on Mac OS X";
+    homepage = "https://pythonhosted.org/pyobjc-framework-SecurityFoundation/";
+    license = licenses.mit;
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 030680d809a8..ac761de4110d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5482,6 +5482,8 @@ in {
 
   pyobjc-framework-Security = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Security { });
 
+  pyobjc-framework-SecurityFoundation = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-SecurityFoundation { });
+
   pyobjc-framework-ServiceManagement = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-ServiceManagement { });
 
   pyobjc-framework-Speech = enabledIfDarwin (callPackage ../development/python-modules/pyobjc-framework-Speech { });
