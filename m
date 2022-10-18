From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.libpyfoscam: disable on older Python releases
Date: Tue, 18 Oct 2022 10:49:57 +0000
Message-ID: <196572.patch.36fd12ad76a1@nixpkgs.nixlore.dev>
In-Reply-To: <196572@nixpkgs.nixlore.dev>
References: <196572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196572/commits/36fd12ad76a195a7a21d760984610bc0f106093e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update meta
---
 .../python-modules/libpyfoscam/default.nix           | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/libpyfoscam/default.nix b/pkgs/development/python-modules/libpyfoscam/default.nix
index e9a5528b07d9..519d57eb8c58 100644
--- a/pkgs/development/python-modules/libpyfoscam/default.nix
+++ b/pkgs/development/python-modules/libpyfoscam/default.nix
@@ -1,25 +1,31 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "libpyfoscam";
   version = "1.2.1";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-2E6zQT86UEOKoFnAfXfeWt352HIdOQZBGy5vR0WQO6Y=";
+    hash = "sha256-2E6zQT86UEOKoFnAfXfeWt352HIdOQZBGy5vR0WQO6Y=";
   };
 
   # tests need access to a camera
   doCheck = false;
 
-  pythonImportsCheck = [ "libpyfoscam" ];
+  pythonImportsCheck = [
+    "libpyfoscam"
+  ];
 
   meta = with lib; {
     description = "Python Library for Foscam IP Cameras";
-    homepage = "https://github.com/viswa-swami/python-foscam";
+    homepage = "https://github.com/krmarien/python-foscam";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ dotlambda ];
   };
