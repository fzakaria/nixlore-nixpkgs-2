From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.zigpy-homeassistant: Rename from zigpy since that's another pypi package
Date: Sat, 23 May 2020 20:46:45 +0000
Message-ID: <88715.patch.efdf8d83d8dc@nixpkgs.nixlore.dev>
In-Reply-To: <88715@nixpkgs.nixlore.dev>
References: <88715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88715/commits/efdf8d83d8dcf3d6fcf461173afb29f8ab3fef13
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flux-led/default.nix       |  3 +--
 .../python-modules/zha-quirks/default.nix     |  4 +--
 .../python-modules/zigpy-deconz/default.nix   |  4 +--
 .../zigpy-homeassistant/default.nix           | 25 +++++++++++++++++++
 .../python-modules/zigpy/default.nix          | 25 -------------------
 pkgs/top-level/python-packages.nix            |  4 +--
 6 files changed, 32 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/zigpy-homeassistant/default.nix
 delete mode 100644 pkgs/development/python-modules/zigpy/default.nix

diff --git a/pkgs/development/python-modules/flux-led/default.nix b/pkgs/development/python-modules/flux-led/default.nix
index 1cbfca78462f..ca65854d91a6 100644
--- a/pkgs/development/python-modules/flux-led/default.nix
+++ b/pkgs/development/python-modules/flux-led/default.nix
@@ -1,6 +1,5 @@
 { stdenv, buildPythonPackage, fetchFromGitHub
-, aiohttp, zigpy
-, pytest, isPy27 }:
+, isPy27 }:
 
 buildPythonPackage rec {
   pname = "flux_led";
diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
index d819a881f9f1..264f602510e4 100644
--- a/pkgs/development/python-modules/zha-quirks/default.nix
+++ b/pkgs/development/python-modules/zha-quirks/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi
-, aiohttp, zigpy
+, aiohttp, zigpy-homeassistant
 , pytest }:
 
 buildPythonPackage rec {
@@ -7,7 +7,7 @@ buildPythonPackage rec {
   version = "0.0.30";
 
   nativeBuildInputs = [ pytest ];
-  buildInputs = [ aiohttp zigpy ];
+  buildInputs = [ aiohttp zigpy-homeassistant ];
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/zigpy-deconz/default.nix b/pkgs/development/python-modules/zigpy-deconz/default.nix
index c9df7824093f..37a04b8a25d7 100644
--- a/pkgs/development/python-modules/zigpy-deconz/default.nix
+++ b/pkgs/development/python-modules/zigpy-deconz/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi
-, aiohttp, crccheck, pyserial, pyserial-asyncio, pycryptodome, zigpy
+, aiohttp, crccheck, pyserial, pyserial-asyncio, pycryptodome, zigpy-homeassistant
 , pytest }:
 
 buildPythonPackage rec {
@@ -8,7 +8,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ pytest ];
   buildInputs = [ aiohttp crccheck pycryptodome ];
-  propagatedBuildInputs = [ pyserial pyserial-asyncio zigpy ];
+  propagatedBuildInputs = [ pyserial pyserial-asyncio zigpy-homeassistant ];
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/zigpy-homeassistant/default.nix b/pkgs/development/python-modules/zigpy-homeassistant/default.nix
new file mode 100644
index 000000000000..726f1fde4e64
--- /dev/null
+++ b/pkgs/development/python-modules/zigpy-homeassistant/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, aiohttp, crccheck, pycryptodome, pycrypto
+, pytest, pytest-asyncio, asynctest }:
+
+buildPythonPackage rec {
+  pname = "zigpy-homeassistant";
+  version = "0.11.0";
+
+  nativeBuildInputs = [ pytest pytest-asyncio asynctest ];
+  buildInputs = [ aiohttp pycryptodome ];
+  propagatedBuildInputs = [ crccheck pycrypto ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "021wg9yhz8dsif60r8s5621mf63bsayjjb2bimhq0am03ql0fysl";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Library implementing a ZigBee stack";
+    homepage = "https://github.com/zigpy/zigpy";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ etu ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
deleted file mode 100644
index 726f1fde4e64..000000000000
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi
-, aiohttp, crccheck, pycryptodome, pycrypto
-, pytest, pytest-asyncio, asynctest }:
-
-buildPythonPackage rec {
-  pname = "zigpy-homeassistant";
-  version = "0.11.0";
-
-  nativeBuildInputs = [ pytest pytest-asyncio asynctest ];
-  buildInputs = [ aiohttp pycryptodome ];
-  propagatedBuildInputs = [ crccheck pycrypto ];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "021wg9yhz8dsif60r8s5621mf63bsayjjb2bimhq0am03ql0fysl";
-  };
-
-  meta = with stdenv.lib; {
-    description = "Library implementing a ZigBee stack";
-    homepage = "https://github.com/zigpy/zigpy";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ etu ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c8533172d05..beea83a5cf9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2590,10 +2590,10 @@ in {
 
   zict = callPackage ../development/python-modules/zict { };
 
-  zigpy = callPackage ../development/python-modules/zigpy { };
-
   zigpy-deconz = callPackage ../development/python-modules/zigpy-deconz { };
 
+  zigpy-homeassistant = callPackage ../development/python-modules/zigpy-homeassistant { };
+
   digital-ocean = callPackage ../development/python-modules/digitalocean { };
 
   digi-xbee = callPackage ../development/python-modules/digi-xbee { };
