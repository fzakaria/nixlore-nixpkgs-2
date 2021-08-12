From: "Pooya Moradi" <pvonmoradi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] apio: move the directory to pkgs/development/embedded/fpga/
Date: Thu, 12 Aug 2021 19:02:28 +0000
Message-ID: <133653.patch.5e0993a300ee@nixpkgs.nixlore.dev>
In-Reply-To: <133653@nixpkgs.nixlore.dev>
References: <133653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133653/commits/5e0993a300ee6fd3a19a034b23e355705e41c1d6
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/fpga/apio/default.nix            | 69 +++++++++++++++++++
 pkgs/development/tools/misc/apio/default.nix  | 69 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 70 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/development/embedded/fpga/apio/default.nix
 delete mode 100644 pkgs/development/tools/misc/apio/default.nix

diff --git a/pkgs/development/embedded/fpga/apio/default.nix b/pkgs/development/embedded/fpga/apio/default.nix
new file mode 100644
index 000000000000..95de28113f84
--- /dev/null
+++ b/pkgs/development/embedded/fpga/apio/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, click
+, semantic-version
+, requests
+, colorama
+, pyserial
+, wheel
+, setuptools
+, tinyprog
+, pytestCheckHook
+}:
+
+buildPythonApplication rec {
+  pname = "apio";
+  version = "0.7.6";
+  format = "flit";
+
+  src = fetchFromGitHub {
+    owner = "FPGAwars";
+    repo = "apio";
+    rev = "v${version}";
+    sha256 = "sha256-KmqxwYKsvcTSuUSVXgegR47y9VeU/vICbYWD7z3aDRM=";
+  };
+
+  postPatch = ''
+    substituteInPlace apio/managers/scons.py --replace \
+      'return "tinyprog --libusb --program"' \
+      'return "${tinyprog}/bin/tinyprog --libusb --program"'
+    substituteInPlace apio/util.py --replace \
+      '_command = join(get_bin_dir(), "tinyprog")' \
+      '_command = "${tinyprog}/bin/tinyprog"'
+
+    # semantic-version seems to not support version numbers like the one of tinyprog in Nixpkgs (1.0.24.dev114+gxxxxxxx).
+    # See https://github.com/rbarrois/python-semanticversion/issues/47.
+    # This leads to an error like "Error: Invalid version string: '1.0.24.dev114+g97f6353'"
+    # when executing "apio upload" for a TinyFPGA.
+    # Replace the dot with a dash to work around this problem.
+    substituteInPlace apio/managers/scons.py --replace \
+        'version = semantic_version.Version(pkg_version)' \
+        'version = semantic_version.Version(pkg_version.replace(".dev", "-dev"))'
+  '';
+
+  propagatedBuildInputs = [
+    click
+    semantic-version
+    requests
+    colorama
+    pyserial
+    wheel
+    setuptools # needs pkg_resources at runtime (technically not needed when tinyprog is also in this list because of the propagatedBuildInputs of tinyprog)
+
+    tinyprog # needed for upload to TinyFPGA
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "--offline" ];
+
+  meta = with lib; {
+    description = "Open source ecosystem for open FPGA boards";
+    homepage = "https://github.com/FPGAwars/apio";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ Luflosi ];
+  };
+}
diff --git a/pkgs/development/tools/misc/apio/default.nix b/pkgs/development/tools/misc/apio/default.nix
deleted file mode 100644
index 95de28113f84..000000000000
--- a/pkgs/development/tools/misc/apio/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, click
-, semantic-version
-, requests
-, colorama
-, pyserial
-, wheel
-, setuptools
-, tinyprog
-, pytestCheckHook
-}:
-
-buildPythonApplication rec {
-  pname = "apio";
-  version = "0.7.6";
-  format = "flit";
-
-  src = fetchFromGitHub {
-    owner = "FPGAwars";
-    repo = "apio";
-    rev = "v${version}";
-    sha256 = "sha256-KmqxwYKsvcTSuUSVXgegR47y9VeU/vICbYWD7z3aDRM=";
-  };
-
-  postPatch = ''
-    substituteInPlace apio/managers/scons.py --replace \
-      'return "tinyprog --libusb --program"' \
-      'return "${tinyprog}/bin/tinyprog --libusb --program"'
-    substituteInPlace apio/util.py --replace \
-      '_command = join(get_bin_dir(), "tinyprog")' \
-      '_command = "${tinyprog}/bin/tinyprog"'
-
-    # semantic-version seems to not support version numbers like the one of tinyprog in Nixpkgs (1.0.24.dev114+gxxxxxxx).
-    # See https://github.com/rbarrois/python-semanticversion/issues/47.
-    # This leads to an error like "Error: Invalid version string: '1.0.24.dev114+g97f6353'"
-    # when executing "apio upload" for a TinyFPGA.
-    # Replace the dot with a dash to work around this problem.
-    substituteInPlace apio/managers/scons.py --replace \
-        'version = semantic_version.Version(pkg_version)' \
-        'version = semantic_version.Version(pkg_version.replace(".dev", "-dev"))'
-  '';
-
-  propagatedBuildInputs = [
-    click
-    semantic-version
-    requests
-    colorama
-    pyserial
-    wheel
-    setuptools # needs pkg_resources at runtime (technically not needed when tinyprog is also in this list because of the propagatedBuildInputs of tinyprog)
-
-    tinyprog # needed for upload to TinyFPGA
-  ];
-
-  checkInputs = [
-    pytestCheckHook
-  ];
-
-  pytestFlagsArray = [ "--offline" ];
-
-  meta = with lib; {
-    description = "Open source ecosystem for open FPGA boards";
-    homepage = "https://github.com/FPGAwars/apio";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ Luflosi ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 860c3c16579c..31663f1f2b4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1154,7 +1154,7 @@ with pkgs;
 
   arduino-mk = callPackage ../development/embedded/arduino/arduino-mk {};
 
-  apio = python3Packages.callPackage ../development/tools/misc/apio { };
+  apio = python3Packages.callPackage ../development/embedded/fpga/apio { };
 
   apitrace = libsForQt514.callPackage ../applications/graphics/apitrace {};
 
