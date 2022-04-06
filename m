From: "Stefan Schwarz" <ssz@bitsbeats.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagstamon: 3.2.1 -> 3.8.0
Date: Wed, 06 Apr 2022 10:22:43 +0000
Message-ID: <167512.patch.d997b0ab3537@nixpkgs.nixlore.dev>
In-Reply-To: <167512@nixpkgs.nixlore.dev>
References: <167512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167512/commits/d997b0ab3537afd016d1af9fb756cdb4d77e6083
X-GitHub-Login: foosinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nagstamon/default.nix | 46 +++++++++++++++++++--------
 1 file changed, 33 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
index e9f76dbf22d9..cf9b903e3681 100644
--- a/pkgs/tools/misc/nagstamon/default.nix
+++ b/pkgs/tools/misc/nagstamon/default.nix
@@ -1,27 +1,47 @@
-{ lib, fetchurl, pythonPackages }:
+{ lib, fetchFromGitHub, python39Packages, wrapQtAppsHook }:
 
-pythonPackages.buildPythonApplication rec {
+let
   pname = "nagstamon";
-  version = "3.2.1";
+  version = "v3.8.0";
+in python39Packages.buildPythonApplication rec {
+  inherit pname;
+  inherit version;
 
-  src = fetchurl {
-    url = "https://nagstamon.ifw-dresden.de/files/stable/Nagstamon-${version}.tar.gz";
-    sha256 = "1048x55g3nlyyggn6a36xmj24w4hv08llg58f4hzc0fwg074cd58";
+  src = fetchFromGitHub {
+    owner = "HenriWahl";
+    repo = "Nagstamon";
+    rev = "${version}";
+    sha256 = "0a8aqw44z58pabsgxlvndnmzzvc50wrb4g12yp6zgajn40b2l8pw";
   };
 
-  # Test assumes darwin
   doCheck = false;
 
-  propagatedBuildInputs = with pythonPackages; [ configparser pyqt5 psutil requests
-     beautifulsoup4 keyring requests-kerberos kerberos lxml ];
+  nativeBuildInputs = [ wrapQtAppsHook ];
+  postFixup = ''
+    wrapQtApp $out/bin/nagstamon.py
+  '';
+
+  propagatedBuildInputs = with python39Packages; [
+    beautifulsoup4
+    configparser
+    dateutil
+    kerberos
+    keyring
+    lxml
+    psutil
+    pyqt5_with_qtmultimedia
+    requests
+    requests-kerberos
+    setuptools
+    xlib
+  ];
 
   meta = with lib; {
     description = "A status monitor for the desktop";
     homepage = "https://nagstamon.ifw-dresden.de/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ pSub ];
-    # fails to install with:
-    # TypeError: cannot unpack non-iterable bool object
-    broken = true;
+    maintainers = with maintainers; [ foosinn ];
+    inherit version;
   };
 }
+
