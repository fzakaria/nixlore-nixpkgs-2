From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] phonemizer: init at 2.2
Date: Fri, 19 Jun 2020 07:41:52 +0000
Message-ID: <91083.patch.13dfb9330ae4@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/13dfb9330ae480b9e46cf9cf9475befb2ca35b90
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/phonemizer/default.nix     | 62 +++++++++++++++++++
 .../phonemizer/espeak-path.patch              | 13 ++++
 .../phonemizer/festival-path.patch            | 13 ++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 90 insertions(+)
 create mode 100644 pkgs/development/python-modules/phonemizer/default.nix
 create mode 100644 pkgs/development/python-modules/phonemizer/espeak-path.patch
 create mode 100644 pkgs/development/python-modules/phonemizer/festival-path.patch

diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
new file mode 100644
index 000000000000..09a321f807b7
--- /dev/null
+++ b/pkgs/development/python-modules/phonemizer/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, substituteAll
+, buildPythonApplication
+, fetchPypi
+, python3Packages
+, pkgs
+, joblib
+, segments
+, attrs
+, espeak-ng
+, festival
+, pytest
+, pytestrunner
+, pytestcov
+}:
+
+buildPythonApplication rec {
+  pname = "phonemizer";
+  version = "2.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16hpfgzvc6r6f8khjqr62hdwsa6vhv6sxphg0879i1jfyaq5008b";
+  };
+
+  postPatch = ''
+    sed -i -e '/\'pytest-runner\'/d setup.py
+  '';
+
+  patches = [
+    (substituteAll {
+      src = ./espeak-path.patch;
+      espeak = "${lib.getBin espeak-ng}/bin/espeak";
+    })
+    (substituteAll {
+      src = ./festival-path.patch;
+      festival = "${lib.getBin festival}/bin/festival";
+    })
+  ];
+
+  propagatedBuildInputs = [
+    joblib
+    segments
+    attrs
+  ];
+
+  # tests fail in test_festival.py
+  #doCheck = false;
+
+  checkInputs = [
+    pytest
+    pytestrunner
+    pytestcov
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/bootphon/phonemizer";
+    description = "Simple text to phones converter for multiple languages";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/development/python-modules/phonemizer/espeak-path.patch b/pkgs/development/python-modules/phonemizer/espeak-path.patch
new file mode 100644
index 000000000000..6d62fac803f0
--- /dev/null
+++ b/pkgs/development/python-modules/phonemizer/espeak-path.patch
@@ -0,0 +1,13 @@
+diff --git a/phonemizer/backend/espeak.py b/phonemizer/backend/espeak.py
+index 944cc07..d5d252a 100644
+--- a/phonemizer/backend/espeak.py
++++ b/phonemizer/backend/espeak.py
+@@ -36,7 +36,7 @@ _ESPEAK_FLAGS_RE = re.compile(r'\(.+?\)')
+ # a global variable being used to overload the default espeak installed on the
+ # system. The user can choose an alternative espeak with the method
+ # EspeakBackend.set_espeak_path().
+-_ESPEAK_DEFAULT_PATH = None
++_ESPEAK_DEFAULT_PATH = "@espeak@"
+ 
+ 
+ class BaseEspeakBackend(BaseBackend):
diff --git a/pkgs/development/python-modules/phonemizer/festival-path.patch b/pkgs/development/python-modules/phonemizer/festival-path.patch
new file mode 100644
index 000000000000..9509a38854c2
--- /dev/null
+++ b/pkgs/development/python-modules/phonemizer/festival-path.patch
@@ -0,0 +1,13 @@
+diff --git a/phonemizer/backend/festival.py b/phonemizer/backend/festival.py
+index b5bc56d..4832030 100644
+--- a/phonemizer/backend/festival.py
++++ b/phonemizer/backend/festival.py
+@@ -32,7 +32,7 @@ from phonemizer.utils import get_package_resource
+ # a global variable being used to overload the default festival installed on
+ # the system. The user can choose an alternative espeak with the method
+ # FestivalBackend.set_festival_path().
+-_FESTIVAL_DEFAULT_PATH = None
++_FESTIVAL_DEFAULT_PATH = "@festival@"
+ 
+ 
+ class FestivalBackend(BaseBackend):
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbd793f152fa..2c5547a7a4ee 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5024,6 +5024,8 @@ in {
 
   periodictable = callPackage ../development/python-modules/periodictable { };
 
+  phonemizer = callPackage ../development/python-modules/phonemizer { };
+
   pgcli = callPackage ../development/tools/database/pgcli {};
 
   pg8000 = callPackage ../development/python-modules/pg8000 { };
