From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cryptography_2_9: Allow to use version 2.9 with Python3
Date: Wed, 16 Sep 2020 18:03:22 +0000
Message-ID: <98118.patch.396b36573e26@nixpkgs.nixlore.dev>
In-Reply-To: <98118@nixpkgs.nixlore.dev>
References: <98118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98118/commits/396b36573e26aa5fe5af06043560c25ec613f6bf
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 pkgs/development/python-modules/cryptography/2.9.nix       | 4 ++--
 .../python-modules/cryptography/vectors-2.9.nix            | 4 ++--
 pkgs/top-level/python-packages.nix                         | 7 +++++--
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/2.9.nix b/pkgs/development/python-modules/cryptography/2.9.nix
index 6a6187e5693d..266d3e629247 100644
--- a/pkgs/development/python-modules/cryptography/2.9.nix
+++ b/pkgs/development/python-modules/cryptography/2.9.nix
@@ -5,7 +5,7 @@
 , isPy27
 , ipaddress
 , openssl
-, cryptography_vectors
+, cryptography_vectors_2_9
 , darwin
 , packaging
 , six
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   ++ stdenv.lib.optionals isPy27 [ ipaddress enum34 ];
 
   checkInputs = [
-    cryptography_vectors
+    cryptography_vectors_2_9
     hypothesis
     iso8601
     pretend
diff --git a/pkgs/development/python-modules/cryptography/vectors-2.9.nix b/pkgs/development/python-modules/cryptography/vectors-2.9.nix
index 096eab77bec3..bc02e6cd52c8 100644
--- a/pkgs/development/python-modules/cryptography/vectors-2.9.nix
+++ b/pkgs/development/python-modules/cryptography/vectors-2.9.nix
@@ -1,9 +1,9 @@
-{ buildPythonPackage, fetchPypi, lib, cryptography }:
+{ buildPythonPackage, fetchPypi, lib, cryptography_2_9 }:
 
 buildPythonPackage rec {
   pname = "cryptography_vectors";
   # The test vectors must have the same version as the cryptography package:
-  version = cryptography.version;
+  version = cryptography_2_9.version;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71723b1b2d87..4d0964fb4617 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1328,15 +1328,18 @@ in {
   cryptacular = callPackage ../development/python-modules/cryptacular { };
 
   cryptography = if isPy27 then
-    callPackage ../development/python-modules/cryptography/2.9.nix { }
+    cryptography_2_9
   else
     callPackage ../development/python-modules/cryptography { };
 
   cryptography_vectors = if isPy27 then
-    callPackage ../development/python-modules/cryptography/vectors-2.9.nix { }
+    cryptography_vectors_2_9
   else
     callPackage ../development/python-modules/cryptography/vectors.nix { };
 
+  cryptography_2_9 = callPackage ../development/python-modules/cryptography/2.9.nix { };
+  cryptography_vectors_2_9 = callPackage ../development/python-modules/cryptography/vectors-2.9.nix { };
+
   csscompressor = callPackage ../development/python-modules/csscompressor { };
 
   cssmin = callPackage ../development/python-modules/cssmin { };
