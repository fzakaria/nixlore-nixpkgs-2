From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/69] python310Packages.solo-python: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:52 +0000
Message-ID: <251880.patch.cdcfefea3eae@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/cdcfefea3eae95f631ced83ac44d5c2f20c61648
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/solo-python/default.nix      | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
index b0166c303d7dd..7066d02a737b1 100644
--- a/pkgs/development/python-modules/solo-python/default.nix
+++ b/pkgs/development/python-modules/solo-python/default.nix
@@ -1,11 +1,13 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , pythonOlder
 , click
 , cryptography
 , ecdsa
 , fido2
+, flit-core
 , intelhex
 , pyserial
 , pyusb
@@ -15,7 +17,7 @@
 buildPythonPackage rec {
   pname = "solo-python";
   version = "0.1.1";
-  format = "flit";
+  format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
@@ -26,6 +28,19 @@ buildPythonPackage rec {
     hash = "sha256-XVPYr7JwxeZfZ68+vQ7a7MNiAfJ2bvMbM3R1ryVJ+OU=";
   };
 
+  patches = [
+    # https://github.com/solokeys/solo1-cli/pull/166
+    (fetchpatch {
+      name = "replace-flit-with-flit-core.patch";
+      url = "https://github.com/solokeys/solo1-cli/commit/d6abda1fa5b061d8d96c4d4bb6b8da3ba48591e6.patch";
+      hash = "sha256-dDphWP7g0C8yE9Pi0ObPq/8m749GV21FZq9cSIT5FkE=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
   propagatedBuildInputs = [
     click
     cryptography
