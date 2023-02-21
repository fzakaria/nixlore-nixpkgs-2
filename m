From: "FaustXVI" <1016863+FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/26] Add hacky way to get dotenv to a version expected by manim voiceover
Date: Tue, 21 Feb 2023 17:55:04 +0000
Message-ID: <217532.patch.bf5d7f2cc497@nixpkgs.nixlore.dev>
In-Reply-To: <217532@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532/commits/bf5d7f2cc49703e9dc167d910d3ad1175021413c
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manim-voiceover/default.nix               |  4 +-
 .../python-dotenv-0_21/default.nix            | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 47 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/python-dotenv-0_21/default.nix

diff --git a/pkgs/development/python-modules/manim-voiceover/default.nix b/pkgs/development/python-modules/manim-voiceover/default.nix
index 79917019195f..f6c0037d03f3 100644
--- a/pkgs/development/python-modules/manim-voiceover/default.nix
+++ b/pkgs/development/python-modules/manim-voiceover/default.nix
@@ -9,7 +9,7 @@
 , humanhash3
 , sox
 , pip
-, python-dotenv
+, python-dotenv-0_21
 , gtts
 , pynput
 , pyaudio
@@ -55,7 +55,7 @@ buildPythonPackage rec {
     mutagen
     pydub
     humanhash3
-    python-dotenv
+    python-dotenv-0_21
     sox
     pygobject3
     intltool
diff --git a/pkgs/development/python-modules/python-dotenv-0_21/default.nix b/pkgs/development/python-modules/python-dotenv-0_21/default.nix
new file mode 100644
index 000000000000..85e5034d6ebc
--- /dev/null
+++ b/pkgs/development/python-modules/python-dotenv-0_21/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, click
+, fetchPypi
+, ipython
+, mock
+, pytestCheckHook
+, pythonOlder
+, sh
+}:
+
+buildPythonPackage rec {
+  pname = "python-dotenv";
+  version = "0.21.0";
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-t30IJ0Y549NBRd+mxwCOZt8PBLe+enX9DVKSwZHXkEU=";
+  };
+
+  propagatedBuildInputs = [ click ];
+
+  checkInputs = [
+    ipython
+    mock
+    pytestCheckHook
+    sh
+  ];
+
+  disabledTests = [
+    "cli"
+  ];
+
+  pythonImportsCheck = [ "dotenv" ];
+
+  meta = with lib; {
+    description = "Add .env support to your django/flask apps in development and deployments";
+    homepage = "https://github.com/theskumar/python-dotenv";
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ erikarvstedt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d07307e221d..056696b6bad9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11730,6 +11730,8 @@ self: super: with self; {
 
   python-dotenv = callPackage ../development/python-modules/python-dotenv { };
 
+  python-dotenv-0_21 = callPackage ../development/python-modules/python-dotenv-0_21 { };
+
   python-editor = callPackage ../development/python-modules/python-editor { };
 
   python-family-hub-local = callPackage ../development/python-modules/python-family-hub-local { };
