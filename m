From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Fri, 07 Oct 2022 17:59:12 +0000
Message-ID: <194954.patch.efcbc9daf5d5@nixpkgs.nixlore.dev>
In-Reply-To: <194954@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954/commits/efcbc9daf5d58ca55272de33a510932b8f2db7da
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bip_utils/default.nix      | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bip_utils/default.nix b/pkgs/development/python-modules/bip_utils/default.nix
index 737dad3550cc..ec351457a222 100644
--- a/pkgs/development/python-modules/bip_utils/default.nix
+++ b/pkgs/development/python-modules/bip_utils/default.nix
@@ -4,22 +4,39 @@
 , pythonOlder
 , ecdsa
 , pysha3
+, coincurve
+, pynacl
+, crcmod
+, ed25519-blake2b
+, py-sr25519-bindings
+, cbor2
+, pycryptodome
 }:
 
 buildPythonPackage rec {
   pname = "bip_utils";
-  version = "2.5.1";
+  version = "2.7.0";
 
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "ebellocchia";
     repo = pname;
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-lH8hd+JA1FhGH60MYIIuwHjr/4wFbYeuw/hd60kr1xc=";
+    rev = "v${version}";
+    sha256 = "sha256-m7/CC5/T6qR2Ot4y5WQlzOAR0czz6XHCjJskES+2nns=";
   };
 
-  propagatedBuildInputs = [ ecdsa pysha3 ];
+  propagatedBuildInputs = [
+    ecdsa
+    pysha3
+    cbor2
+    pynacl
+    coincurve
+    crcmod
+    ed25519-blake2b
+    py-sr25519-bindings
+    pycryptodome
+  ];
 
   pythonImportsCheck = [
     "bip_utils"
@@ -29,6 +46,6 @@ buildPythonPackage rec {
     description = "Implementation of BIP39, BIP32, BIP44, BIP49 and BIP84 for wallet seeds, keys and addresses generation";
     homepage = "https://github.com/ebellocchia/bip_utils";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ prusnak ];
+    maintainers = with lib.maintainers; [ prusnak stargate01 ];
   };
 }
