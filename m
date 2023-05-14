From: "Charles Baynham" <charles.baynham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-aravis: init at 0.5
Date: Sun, 14 May 2023 15:31:53 +0000
Message-ID: <231866.patch.82384915e79e@nixpkgs.nixlore.dev>
In-Reply-To: <231866@nixpkgs.nixlore.dev>
References: <231866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231866/commits/82384915e79e7507f730a2fecff562aa9347360f
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-aravis/default.nix  | 46 +++++++++++++++++++
 .../patch_to_add_aravis_envvar.diff           | 16 +++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-aravis/default.nix
 create mode 100644 pkgs/development/python-modules/python-aravis/patch_to_add_aravis_envvar.diff

diff --git a/pkgs/development/python-modules/python-aravis/default.nix b/pkgs/development/python-modules/python-aravis/default.nix
new file mode 100644
index 000000000000..94b276243aa0
--- /dev/null
+++ b/pkgs/development/python-modules/python-aravis/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchFromGitHub
+, substituteAll
+, aravis
+, buildPythonPackage
+, numpy
+, pygobject3
+}:
+
+buildPythonPackage rec {
+  pname = "python-aravis";
+  version = "0.5";
+  src = fetchFromGitHub {
+    owner = "SintefManufacturing";
+    repo = "python-aravis";
+    rev = "5750250cedb9b96d7a0172c0da9c1811b6b817af";
+    sha256 = "sha256-PQfi9ehGHJMFkMj9Wp0D9u2/iaqOz44B39/dpYJJPCs=";
+  };
+  propagatedBuildInputs = [
+    numpy
+    pygobject3
+
+    aravis
+  ];
+
+  patches = [
+    (substituteAll {
+      aravisPath = aravis.lib;
+      src = ./patch_to_add_aravis_envvar.diff;
+    })
+  ];
+
+  preBuild = ''
+    # Override make_deb.py so that it doesn't try to call git
+    echo "import aravis" > make_deb.py
+    echo "DEBVERSION=aravis.__version__" >> make_deb.py
+  '';
+
+  meta = with lib; {
+    description = "Pythonic interface to the auto-generated aravis bindings";
+    homepage = "https://github.com/SintefManufacturing/python-aravis";
+    changelog = "https://github.com/SintefManufacturing/python-aravis";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ charlesbaynham ];
+  };
+}
diff --git a/pkgs/development/python-modules/python-aravis/patch_to_add_aravis_envvar.diff b/pkgs/development/python-modules/python-aravis/patch_to_add_aravis_envvar.diff
new file mode 100644
index 000000000000..fd10b091cb67
--- /dev/null
+++ b/pkgs/development/python-modules/python-aravis/patch_to_add_aravis_envvar.diff
@@ -0,0 +1,16 @@
+--- source/aravis.py	2023-05-14 13:56:20.886270207 +0000
++++ aravis_src_modified.py	2023-05-14 13:56:20.886270207 +0000
+@@ -6,7 +6,13 @@
+ import logging
+ import numpy as np
+ import ctypes
++
++### patches by nix ###
++import os
++os.environ["GI_TYPELIB_PATH"] = "@aravisPath@/lib/girepository-1.0/"
++
+ from gi.repository import Aravis
++### end patches by nix ###
+
+ __author__ = "Olivier Roulet-Dubonnet, Morten Lind"
+ __copyright__ = "Copyright 2011-2013, Sintef Raufoss Manufacturing"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9d8ef988b05..436f4ef36d05 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9618,6 +9618,8 @@ self: super: with self; {
 
   python-arango = callPackage ../development/python-modules/python-arango { };
 
+  python-aravis = callPackage ../development/python-modules/python-aravis { };
+
   python-awair = callPackage ../development/python-modules/python-awair { };
 
   python3-saml = callPackage ../development/python-modules/python3-saml { };
