From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.python-rtmidi: 1.5.4 -> 1.5.5
Date: Sat, 19 Aug 2023 06:26:07 +0000
Message-ID: <250117.patch.027907e0335c@nixpkgs.nixlore.dev>
In-Reply-To: <250117@nixpkgs.nixlore.dev>
References: <250117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250117/commits/027907e0335c5daf7a184d3dc26d7adb8cfbaebb
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-rtmidi/default.nix       | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-rtmidi/default.nix b/pkgs/development/python-modules/python-rtmidi/default.nix
index 1d79ad756eab..fbde6d3f918f 100644
--- a/pkgs/development/python-modules/python-rtmidi/default.nix
+++ b/pkgs/development/python-modules/python-rtmidi/default.nix
@@ -6,33 +6,37 @@
 , CoreAudio
 , CoreMIDI
 , CoreServices
+, cython_3
 , fetchPypi
 , flake8
 , libjack2
 , meson-python
+, ninja
 , pkg-config
 , pythonOlder
-, setuptools
 , tox
+, wheel
 }:
 
 buildPythonPackage rec {
   pname = "python-rtmidi";
-  version = "1.5.4";
+  version = "1.5.5";
   format = "pyproject";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "python_rtmidi";
     inherit version;
-    hash = "sha256-sLUGQoDba3iiYvqUFwMbIktSdZBb0OLhccfQ++FFRP0=";
+    hash = "sha256-Pz6bD6SX6BPMC91zsorgeXfJGAPk1VULx8ejShUBy94=";
   };
 
   nativeBuildInputs = [
+    cython_3
     meson-python
+    ninja
     pkg-config
-    setuptools
+    wheel
   ];
 
   buildInputs = [
