From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labgrid: 0.4.1 -> 23.0.1
Date: Thu, 04 May 2023 11:32:35 +0000
Message-ID: <229883.patch.333f427b0361@nixpkgs.nixlore.dev>
In-Reply-To: <229883@nixpkgs.nixlore.dev>
References: <229883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229883/commits/333f427b0361c41eca7a844bff0810dd3d224ad6
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Labgrid changed the version scheme from semantic versioning to calendar
versioning. We also add a patch to unpin all dependencies and use
upstream pyserial which was fixed in NixOS instead of the labgrid fork.

Release Notes: https://github.com/labgrid-project/labgrid/blob/stable-23.0/CHANGES.rst#release-2301-released-apr-26-2023
---
 ...driver-remove-pyserial-version-check.patch | 33 -------------------
 .../python-modules/labgrid/default.nix        | 28 +++++++++++-----
 2 files changed, 20 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/labgrid/0001-serialdriver-remove-pyserial-version-check.patch

diff --git a/pkgs/development/python-modules/labgrid/0001-serialdriver-remove-pyserial-version-check.patch b/pkgs/development/python-modules/labgrid/0001-serialdriver-remove-pyserial-version-check.patch
deleted file mode 100644
index d3e3082b352d..000000000000
--- a/pkgs/development/python-modules/labgrid/0001-serialdriver-remove-pyserial-version-check.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 75baa1751973378cb96fb204b0a18a74e5caa2d1 Mon Sep 17 00:00:00 2001
-From: Rouven Czerwinski <r.czerwinski@pengutronix.de>
-Date: Wed, 17 Feb 2021 14:03:20 +0100
-Subject: [PATCH] serialdriver: remove pyserial version check
-
-This check isn't required on NixOS, since pyserial within NixOS already
-contains the patches.
-
-Signed-off-by: Rouven Czerwinski <r.czerwinski@pengutronix.de>
----
- labgrid/driver/serialdriver.py | 6 ------
- 1 file changed, 6 deletions(-)
-
-diff --git a/labgrid/driver/serialdriver.py b/labgrid/driver/serialdriver.py
-index 126f674e..59a92269 100644
---- a/labgrid/driver/serialdriver.py
-+++ b/labgrid/driver/serialdriver.py
-@@ -27,12 +27,6 @@ class SerialDriver(ConsoleExpectMixin, Driver, ConsoleProtocol):
-         bindings = {"port": "SerialPort", }
-     else:
-         bindings = {"port": {"SerialPort", "NetworkSerialPort"}, }
--    if version.parse(serial.__version__) != version.Version('3.4.0.1'):
--        message = ("The installed pyserial version does not contain important RFC2217 fixes.\n"
--                   "You can install the labgrid fork via:\n"
--                   "pip uninstall pyserial\n"
--                   "pip install https://github.com/labgrid-project/pyserial/archive/v3.4.0.1.zip#egg=pyserial\n")  # pylint: disable=line-too-long
--        warnings.warn(message)
- 
-     txdelay = attr.ib(default=0.0, validator=attr.validators.instance_of(float))
-     timeout = attr.ib(default=3.0, validator=attr.validators.instance_of(float))
--- 
-2.30.0
-
diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index bcae9b88398d..52ab7c783549 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -23,23 +23,35 @@
 
 buildPythonPackage rec {
   pname = "labgrid";
-  version = "0.4.1";
+  version = "23.0.1";
 
   src = fetchFromGitHub {
     owner = "labgrid-project";
     repo = "labgrid";
     rev = "v${version}";
-    sha256 = "0ih04lh1q3dysps4vfmk2rhqqrsimssadsxvbxdsnim2yihrrw47";
+    sha256 = "sha256-k/ReNr4GVrR/ghyzyQAo8NB6Eklno1/0fVMTyZk69SI=";
   };
-
-  patches = [
-    # Pyserial within Nixpkgs already includes the necessary fix, remove the
-    # pyserial version check from labgrid.
-    ./0001-serialdriver-remove-pyserial-version-check.patch
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'ansicolors==1.1.8' 'ansicolors>=1.1.8' \
+      --replace '"attrs==21.4.0"' '"attrs>=21.4.0"' \
+      --replace '"autobahn==21.3.1"' '"autobahn>=21.3.1"' \
+      --replace '"jinja2==3.0.2"' '"jinja2>=3.0.2"' \
+      --replace '"packaging==21.0"' '"packaging>=21.0"' \
+      --replace '"pexpect==4.8.0"' '"pexpect>=4.8.0"' \
+      --replace '"pyserial-labgrid>=3.4.0.1"' '"pyserial>=3.4"' \
+      --replace '"pytest==7.2.2",' "" \
+      --replace '"pyudev==0.22.0"' '"pyudev>=0.22.0"' \
+      --replace '"pyusb==1.2.1"' '"pyusb>=1.2.1"' \
+      --replace '"PyYAML==5.4.1"' '"PyYAML>=5.4.1"' \
+      --replace '"requests==2.26.0"' '"requests>=2.26.0"' \
+      --replace '"xmodem==0.4.6"' '"xmodem>=0.4.6"'
+  '';
 
   nativeBuildInputs = [ setuptools-scm ];
 
+  format = "pyproject";
+
   propagatedBuildInputs = [
     ansicolors
     attrs
