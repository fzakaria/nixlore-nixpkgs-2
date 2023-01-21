From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python311Packages.bunch: use fork
Date: Sat, 21 Jan 2023 15:46:39 +0000
Message-ID: <211952.patch.7a9fe3580927@nixpkgs.nixlore.dev>
In-Reply-To: <211952@nixpkgs.nixlore.dev>
References: <211952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211952/commits/7a9fe3580927ba74d5b5a5b827e33ec8f4406414
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bunch/default.nix          | 33 ++++++++++++++++---
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bunch/default.nix b/pkgs/development/python-modules/bunch/default.nix
index 2758ff5b4185..39c858ebb676 100644
--- a/pkgs/development/python-modules/bunch/default.nix
+++ b/pkgs/development/python-modules/bunch/default.nix
@@ -1,17 +1,40 @@
-{ lib, buildPythonPackage, fetchPypi }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+}:
 
 buildPythonPackage rec {
   pname = "bunch";
-  version = "1.0.1";
+  version = "unstable-2017-11-21";
+  format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1akalx2pd1fjlvrq69plvcx783ppslvikqdm93z2sdybq07pmish";
+  disabled = pythonOlder "3.7";
+
+  # Use a fork as upstream is dead
+  src = fetchFromGitHub {
+    owner = "olivecoder";
+    repo = pname;
+    rev = "71ac9d5c712becd4c502ab3099203731a0f1122e";
+    hash = "sha256-XOgzJkcIqkAJFsKAyt2jSEIxcc0h2gFC15xy5kAs+7s=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "rU" "r"
+  '';
+
+  # No real tests available
   doCheck = false;
 
+  pythonImportsCheck = [
+    "bunch"
+  ];
+
   meta = with lib; {
+    description = "Python dictionary that provides attribute-style access";
+    homepage = "https://github.com/dsc/bunch";
+    license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
 }
