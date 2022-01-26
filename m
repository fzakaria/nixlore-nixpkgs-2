From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.segno: init at 1.4.1
Date: Wed, 26 Jan 2022 23:56:20 +0000
Message-ID: <156923.patch.64df3d931d0f@nixpkgs.nixlore.dev>
In-Reply-To: <156923@nixpkgs.nixlore.dev>
References: <156923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156923/commits/64df3d931d0fa8306f70054157114cc34ca86c23
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/segno/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/segno/default.nix

diff --git a/pkgs/development/python-modules/segno/default.nix b/pkgs/development/python-modules/segno/default.nix
new file mode 100644
index 000000000000..aaf16c2492e9
--- /dev/null
+++ b/pkgs/development/python-modules/segno/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, sphinx
+, sphinx_paramlinks
+, sphinx_rtd_theme
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "segno";
+  version = "1.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-uOkII7erUkkETSLwIikbsG4RIQR3nWM5uvCZf61lbJo=";
+  };
+
+  propagatedBuildInputs = [
+    sphinx
+    sphinx_paramlinks
+    sphinx_rtd_theme
+  ];
+
+  doCheck = false;
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "QR Code and Micro QR Code encoder";
+    homepage = "https://github.com/heuer/segno/";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45d968f3f763..68623fb2976d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8867,6 +8867,8 @@ in {
 
   segments = callPackage ../development/python-modules/segments { };
 
+  segno = callPackage ../development/python-modules/segno { };
+
   selectors2 = callPackage ../development/python-modules/selectors2 { };
 
   selenium = callPackage ../development/python-modules/selenium { };
