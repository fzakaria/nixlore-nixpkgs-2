From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addic7ed-cli: move to top-level
Date: Sun, 15 May 2022 05:54:31 +0000
Message-ID: <173100.patch.e8c3f54a1c7f@nixpkgs.nixlore.dev>
In-Reply-To: <173100@nixpkgs.nixlore.dev>
References: <173100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173100/commits/e8c3f54a1c7fd04240b12a29ae1c19fdca979c86
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/addic7ed-cli/default.nix   | 30 -------------------
 pkgs/tools/misc/addic7ed-cli/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 32 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/development/python-modules/addic7ed-cli/default.nix
 create mode 100644 pkgs/tools/misc/addic7ed-cli/default.nix

diff --git a/pkgs/development/python-modules/addic7ed-cli/default.nix b/pkgs/development/python-modules/addic7ed-cli/default.nix
deleted file mode 100644
index 3ee3a897a906..000000000000
--- a/pkgs/development/python-modules/addic7ed-cli/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib
-, python3Packages
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "addic7ed-cli";
-  version = "1.4.6";
-
-  src = python3Packages.fetchPypi {
-    inherit pname version;
-    sha256 = "182cpwxpdybsgl1nps850ysvvjbqlnx149kri4hxhgm58nqq0qf5";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    requests
-    pyquery
-  ];
-
-  # Tests require network access
-  doCheck = false;
-  pythonImportsCheck = [ "addic7ed_cli" ];
-
-  meta = with lib; {
-    description = "A commandline access to addic7ed subtitles";
-    homepage = "https://github.com/BenoitZugmeyer/addic7ed-cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aethelz ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/misc/addic7ed-cli/default.nix b/pkgs/tools/misc/addic7ed-cli/default.nix
new file mode 100644
index 000000000000..3ee3a897a906
--- /dev/null
+++ b/pkgs/tools/misc/addic7ed-cli/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "addic7ed-cli";
+  version = "1.4.6";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "182cpwxpdybsgl1nps850ysvvjbqlnx149kri4hxhgm58nqq0qf5";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    requests
+    pyquery
+  ];
+
+  # Tests require network access
+  doCheck = false;
+  pythonImportsCheck = [ "addic7ed_cli" ];
+
+  meta = with lib; {
+    description = "A commandline access to addic7ed subtitles";
+    homepage = "https://github.com/BenoitZugmeyer/addic7ed-cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aethelz ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d0f42e685fa..51a595652669 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -987,6 +987,8 @@ with pkgs;
 
   adafruit-ampy = callPackage ../tools/misc/adafruit-ampy { };
 
+  addic7ed-cli = callPackage ../tools/misc/addic7ed-cli { };
+
   addlicense = callPackage ../tools/misc/addlicense { };
 
   adlplug = callPackage ../applications/audio/adlplug {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 13d0c0beaca3..53cbf7401106 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -195,8 +195,6 @@ in {
 
   addict = callPackage ../development/python-modules/addict { };
 
-  addic7ed-cli = callPackage ../development/python-modules/addic7ed-cli { };
-
   adext = callPackage ../development/python-modules/adext { };
 
   adguardhome = callPackage ../development/python-modules/adguardhome { };
