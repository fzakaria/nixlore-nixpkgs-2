From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibftdi: 0.18.1 -> 0.19.0
Date: Thu, 18 Jun 2020 01:54:35 +0000
Message-ID: <90703.patch.4e1d2716aed7@nixpkgs.nixlore.dev>
In-Reply-To: <90703@nixpkgs.nixlore.dev>
References: <90703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90703/commits/4e1d2716aed797c09bd03d4bb490cb56560f80c2
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylibftdi/default.nix          | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pylibftdi/default.nix b/pkgs/development/python-modules/pylibftdi/default.nix
index 54058ae1982d..b2cbd2435b28 100644
--- a/pkgs/development/python-modules/pylibftdi/default.nix
+++ b/pkgs/development/python-modules/pylibftdi/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , buildPythonPackage
 , fetchPypi
 , libftdi1
@@ -7,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "pylibftdi";
-  version = "0.18.1";
+  version = "0.19.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "17c5h4xz1grynbpffngjflk3dlw2g2zbhkwb7h5v4n9rjdv41l5x";
+    sha256 = "0ghjjakifcrnvbmrwmg1323k6kfzp67ykwbvld58ivwjy96wf3mv";
   };
 
   propagatedBuildInputs = [
@@ -21,14 +22,16 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pylibftdi/driver.py \
-      --replace "self._load_library('libusb')" "cdll.LoadLibrary('${libusb1.out}/lib/libusb-1.0.so')" \
-      --replace "self._load_library('libftdi')" "cdll.LoadLibrary('${libftdi1.out}/lib/libftdi1.so')"
+      --replace "self._load_library('libusb')" \
+        "cdll.LoadLibrary('${libusb1.out}/lib/libusb-1.0${stdenv.hostPlatform.extensions.sharedLibrary}')" \
+      --replace "self._load_library('libftdi')" \
+        "cdll.LoadLibrary('${libftdi1.out}/lib/libftdi1${stdenv.hostPlatform.extensions.sharedLibrary}')"
   '';
 
   pythonImportsCheck = [ "pylibftdi" ];
 
   meta = with lib; {
-    homepage = "https://bitbucket.org/codedstructure/pylibftdi/src/default/";
+    homepage = "https://github.com/codedstructure/pylibftdi";
     description = "Minimal pythonic wrapper to Intra2net's libftdi driver for FTDI's USB devices";
     license = licenses.mit;
     maintainers = with maintainers; [ matthuszagh ];
