From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.meshtastic: fix version and add to all-packages
Date: Fri, 06 Jan 2023 23:32:57 +0000
Message-ID: <209394.patch.2d8a6ac00209@nixpkgs.nixlore.dev>
In-Reply-To: <209394@nixpkgs.nixlore.dev>
References: <209394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209394/commits/2d8a6ac0020986ada53a93e19a903e105e966878
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meshtastic/default.nix     |  9 ++++
 .../python-modules/meshtastic/version.patch   | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/meshtastic/version.patch

diff --git a/pkgs/development/python-modules/meshtastic/default.nix b/pkgs/development/python-modules/meshtastic/default.nix
index 0fbfdfb0833c..0e6469757e44 100644
--- a/pkgs/development/python-modules/meshtastic/default.nix
+++ b/pkgs/development/python-modules/meshtastic/default.nix
@@ -73,6 +73,15 @@ buildPythonPackage rec {
     "meshtastic"
   ];
 
+  patches = [
+    ./version.patch
+  ];
+
+  postPatch = ''
+    echo v${version}
+    substituteInPlace meshtastic/__main__.py meshtastic/util.py --replace %VERSION% ${version}
+  '';
+
   disabledTests = [
     # AttributeError: 'HardwareMessage'...
     "test_handleFromRadio_with_my_info"
diff --git a/pkgs/development/python-modules/meshtastic/version.patch b/pkgs/development/python-modules/meshtastic/version.patch
new file mode 100644
index 000000000000..4797341bb038
--- /dev/null
+++ b/pkgs/development/python-modules/meshtastic/version.patch
@@ -0,0 +1,43 @@
+diff --git a/meshtastic/__main__.py b/meshtastic/__main__.py
+index 6a2f31c..bc3e1b4 100644
+--- a/meshtastic/__main__.py
++++ b/meshtastic/__main__.py
+@@ -9,7 +9,6 @@ import platform
+ import sys
+ import time
+ 
+-import pkg_resources
+ import pyqrcode
+ import yaml
+ from google.protobuf.json_format import MessageToDict
+@@ -1351,7 +1350,7 @@ def initParser():
+ 
+     parser.set_defaults(deprecated=None)
+ 
+-    the_version = pkg_resources.get_distribution("meshtastic").version
++    the_version = "%VERSION%"
+     parser.add_argument("--version", action="version", version=f"{the_version}")
+ 
+     parser.add_argument(
+diff --git a/meshtastic/util.py b/meshtastic/util.py
+index 7a5dd10..81b5af9 100644
+--- a/meshtastic/util.py
++++ b/meshtastic/util.py
+@@ -269,7 +269,7 @@ def support_info():
+     print(f"   Machine: {platform.uname().machine}")
+     print(f"   Encoding (stdin): {sys.stdin.encoding}")
+     print(f"   Encoding (stdout): {sys.stdout.encoding}")
+-    the_version = pkg_resources.get_distribution("meshtastic").version
++    the_version = "%VERSION%"
+     pypi_version = check_if_newer_version()
+     if pypi_version:
+         print(
+@@ -599,7 +599,7 @@ def check_if_newer_version():
+         pypi_version = data["info"]["version"]
+     except Exception:
+         pass
+-    act_version = pkg_resources.get_distribution("meshtastic").version
++    act_version = "%VERSION%"
+     if pypi_version and pkg_resources.parse_version(
+         pypi_version
+     ) <= pkg_resources.parse_version(act_version):
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5e355660a49..a027c73b51e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33542,6 +33542,8 @@ with pkgs;
 
   meshlab = libsForQt5.callPackage ../applications/graphics/meshlab { };
 
+  meshtastic = with python3Packages; toPythonApplication meshtastic;
+
   metadata-cleaner = callPackage ../applications/misc/metadata-cleaner { };
 
   metersLv2 = callPackage ../applications/audio/meters_lv2 { };
