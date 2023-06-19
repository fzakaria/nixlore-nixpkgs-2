From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-ev3dev2: rename from python3Packages.ev3dev2
Date: Mon, 19 Jun 2023 04:49:34 +0000
Message-ID: <238513.patch.7ae5f7c4c61f@nixpkgs.nixlore.dev>
In-Reply-To: <238513@nixpkgs.nixlore.dev>
References: <238513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238513/commits/7ae5f7c4c61fce48f32b851d0020907908cd8c20
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd7cf98d5d90c54dc1a2489c134441ade0a41d9a)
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
index c9d0febd30c1..72d0c46d78a6 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -99,6 +99,7 @@ mapAliases ({
   eebrightbox = throw "eebrightbox is unmaintained upstream and has therefore been removed"; # added 2022-02-03
   EasyProcess = easyprocess; # added 2023-02-19
   email_validator = email-validator; # added 2022-06-22
+  ev3dev2 = python-ev3dev2; # added 2023-06-19
   Fabric = fabric; # addedd 2023-02-19
   face_recognition = face-recognition; # added 2022-10-15
   face_recognition_models = face-recognition-models; # added 2022-10-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84e4d1ab4b84..441a6afa092b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3320,8 +3320,6 @@ self: super: with self; {
 
   evaluate = callPackage ../development/python-modules/evaluate { };
 
-  ev3dev2 = callPackage ../development/python-modules/ev3dev2 { };
-
   evdev = callPackage ../development/python-modules/evdev { };
 
   eve = callPackage ../development/python-modules/eve { };
@@ -9742,6 +9740,8 @@ self: super: with self; {
 
   python-ethtool = callPackage ../development/python-modules/python-ethtool { };
 
+  python-ev3dev2 = callPackage ../development/python-modules/python-ev3dev2 { };
+
   python_fedora = callPackage ../development/python-modules/python_fedora { };
 
   python-fontconfig = callPackage ../development/python-modules/python-fontconfig { };
