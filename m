From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledfx: init at 0.10.7
Date: Sun, 12 Dec 2021 23:32:18 +0000
Message-ID: <150490.patch.6eb7a24d69ea@nixpkgs.nixlore.dev>
In-Reply-To: <150490@nixpkgs.nixlore.dev>
References: <150490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150490/commits/6eb7a24d69ea1f90c682845c92af64299d9a9eff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/home-automation/ledfx/default.nix | 61 +++++++++++++++++++
 .../ledfx/drop-pyupdater.patch                | 42 +++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/servers/home-automation/ledfx/default.nix
 create mode 100644 pkgs/servers/home-automation/ledfx/drop-pyupdater.patch

diff --git a/pkgs/servers/home-automation/ledfx/default.nix b/pkgs/servers/home-automation/ledfx/default.nix
new file mode 100644
index 000000000000..238ca4cdd00f
--- /dev/null
+++ b/pkgs/servers/home-automation/ledfx/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+let
+  pname = "ledfx";
+  version = "0.10.7";
+in
+python3.pkgs.buildPythonApplication {
+  inherit pname version;
+  format = "setuptools";
+
+  src = python3.pkgs.fetchPypi {
+    inherit pname version;
+    hash = "sha256:1vm4h62m0ha6i256ggzapv87mzps3x7ji4qwz6gjn60byigg8x6k";
+  };
+
+  patches = [
+    ./drop-pyupdater.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "aiohttp~=3.7.4.post0" "aiohttp" \
+      --replace "sacn==1.5.0" "sacn" \
+      --replace "sentry-sdk~=1.1.0" "sentry-sdk" \
+      --replace "zeroconf<=0.28.8||>=0.30.0" "zeroconf" \
+      --replace '"pyupdater>=4.0.0",' ""
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    aiohttp
+    aiohttp-jinja2
+    aubio
+    cython
+    multidict
+    numpy
+    pyaudio
+    pyserial
+    pyyaml
+    requests
+    sacn
+    sentry-sdk
+    voluptuous
+    zeroconf
+  ];
+
+  # no tests
+  doCheck = false;
+
+  meta = with lib; {
+    description = "LedFx instantaneously transforms audio input into a realtime light show";
+    longDescription = ''
+      LedFx is a real-time music visualization program that streams audio reactive effects to networked LED strips. LedFx can control multiple devices and works great with cheap ESP8266/ESP32 nodes, allowing for cost effective synchronized effects across your entire house!
+    '';
+    homepage = "https://ledfx.app";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/home-automation/ledfx/drop-pyupdater.patch b/pkgs/servers/home-automation/ledfx/drop-pyupdater.patch
new file mode 100644
index 000000000000..3fdd2ee588e3
--- /dev/null
+++ b/pkgs/servers/home-automation/ledfx/drop-pyupdater.patch
@@ -0,0 +1,42 @@
+diff --git a/ledfx/__main__.py b/ledfx/__main__.py
+index 85361d67..4d9d10b9 100644
+--- a/ledfx/__main__.py
++++ b/ledfx/__main__.py
+@@ -23,7 +23,7 @@ import sys
+ import warnings
+ from logging.handlers import RotatingFileHandler
+ 
+-from pyupdater.client import Client
++#from pyupdater.client import Client
+ 
+ import ledfx.config as config_helpers
+ from ledfx.consts import (
+@@ -199,6 +199,8 @@ def installed_via_pip():
+     Returns:
+         boolean
+     """
++    return True
++
+     pip_package_command = subprocess.check_output(
+         [sys.executable, "-m", "pip", "freeze"]
+     )
+@@ -212,6 +214,7 @@ def installed_via_pip():
+ 
+ 
+ def update_ledfx():
++    return
+ 
+     # initialize & refresh in one update, check client
+ 
+diff --git a/setup.py b/setup.py
+index dabea5e0..3546f3c0 100644
+--- a/setup.py
++++ b/setup.py
+@@ -37,7 +37,6 @@ INSTALL_REQUIRES = [
+     "zeroconf<=0.28.8||>=0.30.0",
+     'pywin32>=300; platform_system == "Windows"',
+     "cython>=0.29.21",
+-    "pyupdater>=4.0.0",
+     "sentry-sdk~=1.1.0",
+     "certifi>=2020.12.5",
+     "pyserial>=3.5",
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bc8b1aadfd0..1ac3d9994944 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20952,6 +20952,8 @@ with pkgs;
 
   leafnode = callPackage ../servers/news/leafnode { };
 
+  ledfx = callPackage ../servers/home-automation/ledfx { };
+
   lemmy-server = callPackage ../servers/web-apps/lemmy/server.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
