From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-ev3dev2: rename from python3Packages.ev3dev2
Date: Thu, 15 Jun 2023 13:49:11 +0000
Message-ID: <237935.patch.cd7cf98d5d90@nixpkgs.nixlore.dev>
In-Reply-To: <237935@nixpkgs.nixlore.dev>
References: <237935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237935/commits/cd7cf98d5d90c54dc1a2489c134441ade0a41d9a
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ev3dev2/default.nix        | 37 -------------------
 .../python-modules/python-ev3dev2/default.nix | 37 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 40 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ev3dev2/default.nix
 create mode 100644 pkgs/development/python-modules/python-ev3dev2/default.nix

diff --git a/pkgs/development/python-modules/ev3dev2/default.nix b/pkgs/development/python-modules/ev3dev2/default.nix
deleted file mode 100644
index dc4720e8f903..000000000000
--- a/pkgs/development/python-modules/ev3dev2/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, python
-, pillow
-}:
-
-buildPythonPackage rec {
-  pname = "ev3dev2";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "ev3dev";
-    repo = "ev3dev-lang-python";
-    rev = version;
-    sha256 = "XxsiQs3k5xKb+3RewARbvBbxaztdvdq3w5ZMgTq+kRc=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    echo "${version}" > RELEASE-VERSION
-  '';
-
-  propagatedBuildInputs = [ pillow ];
-
-  checkPhase = ''
-    chmod -R g+rw ./tests/fake-sys/devices/**/*
-    ${python.interpreter} -W ignore::ResourceWarning tests/api_tests.py
-  '';
-
-  meta = with lib; {
-    description = "Python language bindings for ev3dev";
-    homepage = "https://github.com/ev3dev/ev3dev-lang-python";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ emilytrau ];
-  };
-}
diff --git a/pkgs/development/python-modules/python-ev3dev2/default.nix b/pkgs/development/python-modules/python-ev3dev2/default.nix
new file mode 100644
index 000000000000..b5fc2e4fe537
--- /dev/null
+++ b/pkgs/development/python-modules/python-ev3dev2/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, python
+, pillow
+}:
+
+buildPythonPackage rec {
+  pname = "python-ev3dev2";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ev3dev";
+    repo = "ev3dev-lang-python";
+    rev = version;
+    sha256 = "XxsiQs3k5xKb+3RewARbvBbxaztdvdq3w5ZMgTq+kRc=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    echo "${version}" > RELEASE-VERSION
+  '';
+
+  propagatedBuildInputs = [ pillow ];
+
+  checkPhase = ''
+    chmod -R g+rw ./tests/fake-sys/devices/**/*
+    ${python.interpreter} -W ignore::ResourceWarning tests/api_tests.py
+  '';
+
+  meta = with lib; {
+    description = "Python language bindings for ev3dev";
+    homepage = "https://github.com/ev3dev/ev3dev-lang-python";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ emilytrau ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e5edb721f1a3..1d887b287660 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -100,6 +100,7 @@ mapAliases ({
   eebrightbox = throw "eebrightbox is unmaintained upstream and has therefore been removed"; # added 2022-02-03
   EasyProcess = easyprocess; # added 2023-02-19
   email_validator = email-validator; # added 2022-06-22
+  ev3dev2 = python-ev3dev2; # added 2023-06-19
   Fabric = fabric; # addedd 2023-02-19
   face_recognition = face-recognition; # added 2022-10-15
   face_recognition_models = face-recognition-models; # added 2022-10-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de1960c8336d..77cf5878678f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3348,8 +3348,6 @@ self: super: with self; {
 
   evaluate = callPackage ../development/python-modules/evaluate { };
 
-  ev3dev2 = callPackage ../development/python-modules/ev3dev2 { };
-
   evdev = callPackage ../development/python-modules/evdev { };
 
   eve = callPackage ../development/python-modules/eve { };
@@ -9842,6 +9840,8 @@ self: super: with self; {
 
   python-ethtool = callPackage ../development/python-modules/python-ethtool { };
 
+  python-ev3dev2 = callPackage ../development/python-modules/python-ev3dev2 { };
+
   python_fedora = callPackage ../development/python-modules/python_fedora { };
 
   python-fontconfig = callPackage ../development/python-modules/python-fontconfig { };
