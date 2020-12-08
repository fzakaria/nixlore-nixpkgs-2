From: "Evan Stoll" <evan.stoll@rjginc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vncdo: 0.11.2 -> 0.12.0
Date: Tue, 08 Dec 2020 20:30:22 +0000
Message-ID: <106380.patch.2d086a1002fe@nixpkgs.nixlore.dev>
In-Reply-To: <106380@nixpkgs.nixlore.dev>
References: <106380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106380/commits/2d086a1002fef210aad916e94b7555eef7784aba
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Use pythonPackages instead of python2Packages

* Add vncdo to top-level/python-packages so the library can be used by
other Python programs
* Use toPythonApplication for vnc in top-level/all-packages
* run tests if using Python 3+
* move expression to development/python-modules
---
 .../python-modules/vncdo/default.nix          | 38 +++++++++++++++++++
 pkgs/tools/admin/vncdo/default.nix            | 33 ----------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 41 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/python-modules/vncdo/default.nix
 delete mode 100644 pkgs/tools/admin/vncdo/default.nix

diff --git a/pkgs/development/python-modules/vncdo/default.nix b/pkgs/development/python-modules/vncdo/default.nix
new file mode 100644
index 000000000000..ffc01906f459
--- /dev/null
+++ b/pkgs/development/python-modules/vncdo/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchFromGitHub
+, buildPythonPackage, isPy27
+, pillow
+, twisted
+, pexpect
+, nose
+, ptyprocess
+}:
+buildPythonPackage rec {
+  pname = "vncdo";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "sibson";
+    repo = "vncdotool";
+    rev = "v${version}";
+    sha256 = "0h3ccr8zi7xpgn6hz43x1045x5l4bhha7py8x00g8bv6gaqlbwxn";
+  };
+
+  propagatedBuildInputs = [
+    pillow
+    twisted
+    pexpect
+    nose
+    ptyprocess
+  ];
+
+  doCheck = !isPy27;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/sibson/vncdotool";
+    description = "A command line VNC client and python library";
+    license = licenses.mit;
+    maintainers = with maintainers; [ elitak ];
+    platforms = with platforms; linux ++ darwin;
+  };
+
+}
diff --git a/pkgs/tools/admin/vncdo/default.nix b/pkgs/tools/admin/vncdo/default.nix
deleted file mode 100644
index 5ca633a944b2..000000000000
--- a/pkgs/tools/admin/vncdo/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, fetchFromGitHub
-, python2Packages
-}:
-python2Packages.buildPythonPackage {
-  pname = "vncdo";
-  version = "0.11.2";
-
-  src = fetchFromGitHub {
-    owner = "sibson";
-    repo = "vncdotool";
-    rev = "5c03a82dcb5a3bd9e8f741f8a8d0c1ce082f2834";
-    sha256 = "0k03b09ipsz8vp362x7sx7z68mxgqw9qzvkii2f8j9vx2y79rjsh";
-  };
-
-  propagatedBuildInputs = with python2Packages; [
-    pillow
-    twisted
-    pexpect
-    nose
-    ptyprocess
-  ];
-
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    homepage = "https://github.com/sibson/vncdotool";
-    description = "A command line VNC client and python library";
-    license = licenses.mit;
-    maintainers = with maintainers; [ elitak ];
-    platforms = with platforms; linux ++ darwin;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e198d3ca5d16..3e0572a4cf49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8340,7 +8340,7 @@ in
 
   vmtouch = callPackage ../tools/misc/vmtouch { };
 
-  vncdo = callPackage ../tools/admin/vncdo { };
+  vncdo = with python3Packages; toPythonApplication vncdo;
 
   volumeicon = callPackage ../tools/audio/volumeicon { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a316cc2ce91c..a6d4843e972f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7690,6 +7690,8 @@ in {
 
   vmprof = callPackage ../development/python-modules/vmprof { };
 
+  vncdo = callPackage ../development/python-modules/vncdo { };
+
   vobject = callPackage ../development/python-modules/vobject { };
 
   voluptuous = callPackage ../development/python-modules/voluptuous { };
