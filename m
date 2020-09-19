From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sslyze: downgrade cryptography to 2.9
Date: Sat, 19 Sep 2020 02:05:56 +0000
Message-ID: <98255.patch.e625de64b5c0@nixpkgs.nixlore.dev>
In-Reply-To: <98255@nixpkgs.nixlore.dev>
References: <98255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98255/commits/e625de64b5c04cd32a946e0a68db8343764efc62
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sslyze/default.nix | 9 ++-------
 pkgs/top-level/python-packages.nix                 | 2 ++
 2 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sslyze/default.nix b/pkgs/development/python-modules/sslyze/default.nix
index c127f6ea2e56..a7ae6e569334 100644
--- a/pkgs/development/python-modules/sslyze/default.nix
+++ b/pkgs/development/python-modules/sslyze/default.nix
@@ -3,7 +3,7 @@
 , pytest
 , buildPythonPackage
 , nassl
-, cryptography
+, cryptography_2_9
 , typing-extensions
 , faker
 }:
@@ -19,11 +19,6 @@ buildPythonPackage rec {
     sha256 = "06mwzxw6xaqin2gwzcqb9r7qhbyx3k7zcxygxywi2bpxyjv9lq32";
   };
 
-  patchPhase = ''
-    substituteInPlace setup.py \
-      --replace "cryptography>=2.6,<=2.9" "cryptography>=2.6,<=3"
-  '';
-
   checkInputs = [ pytest ];
 
   checkPhase = ''
@@ -40,7 +35,7 @@ buildPythonPackage rec {
       -k "not (TestScanner and test_client_certificate_missing)"
   '';
 
-  propagatedBuildInputs = [ nassl cryptography typing-extensions faker ];
+  propagatedBuildInputs = [ nassl cryptography_2_9 typing-extensions faker ];
 
   meta = with lib; {
     homepage = "https://github.com/nabla-c0d3/sslyze";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0bf49fe1033..149e0cce2b34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1332,6 +1332,8 @@ in {
   else
     callPackage ../development/python-modules/cryptography { };
 
+  cryptography_2_9 = callPackage ../development/python-modules/cryptography/2.9.nix { };
+
   cryptography_vectors = if isPy27 then
     callPackage ../development/python-modules/cryptography/vectors-2.9.nix { }
   else
