From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiolifx: 0.6.8 -> 0.6.9
Date: Wed, 20 Jan 2021 13:46:42 +0000
Message-ID: <110169.patch.e75d7743ffdd@nixpkgs.nixlore.dev>
In-Reply-To: <110169@nixpkgs.nixlore.dev>
References: <110169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110169/commits/e75d7743ffdd8d63ede1b8b7b8cfbfd38c2944df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolifx/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiolifx/default.nix b/pkgs/development/python-modules/aiolifx/default.nix
index 7b33b1c508f8..52cd58fbfe2d 100644
--- a/pkgs/development/python-modules/aiolifx/default.nix
+++ b/pkgs/development/python-modules/aiolifx/default.nix
@@ -1,22 +1,23 @@
 { lib
-, fetchPypi
+, bitstring
 , buildPythonPackage
-, isPy3k
+, fetchPypi
 , ifaddr
-, bitstring
+, isPy3k
 }:
 
 buildPythonPackage rec {
   pname = "aiolifx";
-  version = "0.6.8";
+  version = "0.6.9";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "9f9055bc2a9a72c5eab17e0ce5522edecd6de07e21cf347bf0cffabdabe5570e";
+    sha256 = "sha256-DCjpwFjuUEoH7sEcszO8ZJbSM9oQDcq5wzVJ6etJhcA=";
   };
 
   # tests are not implemented
   doCheck = false;
+  pythonImportsCheck = [ "aiolifx" ];
 
   disabled = !isPy3k;
 
@@ -25,7 +26,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/frawau/aiolifx";
     license = licenses.mit;
-    description = "API for local communication with LIFX devices over a LAN with asyncio";
+    description = "Python API for local communication with LIFX devices over a LAN";
     maintainers = with maintainers; [ netixx ];
   };
 }
