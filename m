From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.wand: rename from Wand
Date: Wed, 01 Jun 2022 02:55:42 +0000
Message-ID: <175677.patch.86ccaac0dec8@nixpkgs.nixlore.dev>
In-Reply-To: <175677@nixpkgs.nixlore.dev>
References: <175677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175677/commits/86ccaac0dec8542488de0db57e3567d5a02c051a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/Wand/default.nix           | 43 ------------------
 .../python-modules/wand/default.nix           | 44 +++++++++++++++++++
 pkgs/servers/calibre-web/default.nix          |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 47 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/Wand/default.nix
 create mode 100644 pkgs/development/python-modules/wand/default.nix

diff --git a/pkgs/development/python-modules/Wand/default.nix b/pkgs/development/python-modules/Wand/default.nix
deleted file mode 100644
index 8535f0afb708..000000000000
--- a/pkgs/development/python-modules/Wand/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, imagemagickBig
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "Wand";
-  version = "0.6.10";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-Nz9KfyhmyGjDHOkQ4fmzapLRMmQKIAaOwXzqMoT+3Fc=";
-  };
-
-  postPatch = ''
-    substituteInPlace wand/api.py --replace \
-      "magick_home = os.environ.get('MAGICK_HOME')" \
-      "magick_home = '${imagemagickBig}'"
-  '';
-
-  checkInputs = [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # https://github.com/emcconville/wand/issues/558
-    "test_forward_fourier_transform"
-    "test_inverse_fourier_transform"
-    # our imagemagick doesn't set MagickReleaseDate
-    "test_configure_options"
-  ];
-
-  passthru.imagemagick = imagemagickBig;
-
-  meta = with lib; {
-    description = "Ctypes-based simple MagickWand API binding for Python";
-    homepage = "http://wand-py.org/";
-    license = [ licenses.mit ];
-    maintainers = with maintainers; [ infinisil ];
-  };
-}
diff --git a/pkgs/development/python-modules/wand/default.nix b/pkgs/development/python-modules/wand/default.nix
new file mode 100644
index 000000000000..396642b0c13a
--- /dev/null
+++ b/pkgs/development/python-modules/wand/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, imagemagickBig
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "wand";
+  version = "0.6.10";
+
+  src = fetchPypi {
+    pname = "Wand";
+    inherit version;
+    sha256 = "sha256-Nz9KfyhmyGjDHOkQ4fmzapLRMmQKIAaOwXzqMoT+3Fc=";
+  };
+
+  postPatch = ''
+    substituteInPlace wand/api.py --replace \
+      "magick_home = os.environ.get('MAGICK_HOME')" \
+      "magick_home = '${imagemagickBig}'"
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # https://github.com/emcconville/wand/issues/558
+    "test_forward_fourier_transform"
+    "test_inverse_fourier_transform"
+    # our imagemagick doesn't set MagickReleaseDate
+    "test_configure_options"
+  ];
+
+  passthru.imagemagick = imagemagickBig;
+
+  meta = with lib; {
+    description = "Ctypes-based simple MagickWand API binding for Python";
+    homepage = "http://wand-py.org/";
+    license = [ licenses.mit ];
+    maintainers = with maintainers; [ infinisil ];
+  };
+}
diff --git a/pkgs/servers/calibre-web/default.nix b/pkgs/servers/calibre-web/default.nix
index 50198b392797..6047eae3c962 100644
--- a/pkgs/servers/calibre-web/default.nix
+++ b/pkgs/servers/calibre-web/default.nix
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
     sqlalchemy
     tornado
     unidecode
-    Wand
+    wand
     werkzeug
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index b9d3fc1835e9..44b34cf2071f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -208,6 +208,7 @@ mapAliases ({
   tvnamer = throw "tvnamer was moved to pkgs.tvnamer"; # added 2021-07-05
   types-cryptography = throw "types-cryptography has been removed because it is obsolete since cryptography version 3.4.4."; # added 2022-05-30
   types-paramiko = throw "types-paramiko has been removed because it was unused."; # added 2022-05-30
+  Wand = wand; # added 2022-11-13
   WazeRouteCalculator = wazeroutecalculator; # added 2021-09-29
   webapp2 = throw "webapp2 is unmaintained since 2012"; # added 2022-05-29
   websocket_client = websocket-client; # added 2021-06-15
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 617356b42c4e..c0496e6189b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11777,7 +11777,7 @@ self: super: with self; {
 
   wallbox = callPackage ../development/python-modules/wallbox { };
 
-  Wand = callPackage ../development/python-modules/Wand { };
+  wand = callPackage ../development/python-modules/wand { };
 
   wandb = callPackage ../development/python-modules/wandb { };
 
