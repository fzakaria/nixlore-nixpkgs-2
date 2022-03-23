From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python39Packages.cryptography-vectors: overwrite name to force hash missmatch when hash wasn't updated
Date: Wed, 23 Mar 2022 05:40:41 +0000
Message-ID: <165378.patch.ecd967167d33@nixpkgs.nixlore.dev>
In-Reply-To: <165378@nixpkgs.nixlore.dev>
References: <165378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165378/commits/ecd967167d33f626d57dc763b63525b8b7283382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/vectors.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
index 577c2c870910..dca72d40e551 100644
--- a/pkgs/development/python-modules/cryptography/vectors.nix
+++ b/pkgs/development/python-modules/cryptography/vectors.nix
@@ -3,10 +3,12 @@
 buildPythonPackage rec {
   pname = "cryptography_vectors";
   # The test vectors must have the same version as the cryptography package:
-  version = cryptography.version;
+  inherit (cryptography) version;
 
-  src = fetchPypi {
-    inherit pname version;
+  src = fetchPypi rec {
+    pname = "cryptography_vectors";
+    inherit version;
+    name = "${pname}-${version}.tar.gz";
     sha256 = "19gs051jbsixxwhlfs4xdxpzg8w1vypzpz3w56bp9x01qwzfbdy6";
   };
 
