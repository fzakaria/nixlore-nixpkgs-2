From: "Patrick Steele" <steele.pat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: correct the versions of previously-broken packages
Date: Thu, 19 Jan 2023 04:25:18 +0000
Message-ID: <211517.patch.e49552ae356d@nixpkgs.nixlore.dev>
In-Reply-To: <211517@nixpkgs.nixlore.dev>
References: <211517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211517/commits/e49552ae356d814eb0a8e81b61f1ba3f600f935a
X-GitHub-Login: prsteele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix       | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b5fee8137685..6a2e9380fcdb 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -115631,15 +115631,14 @@ self: {
     ({ mkDerivation, base, derive-storable, glpk, hspec }:
      mkDerivation {
        pname = "glpk-headers";
-       version = "0.5.0";
-       sha256 = "1v9wq6y4qa6m5l6z27rwgjk0s7q8gklq05djmqspm6c456f1z2q5";
+       version = "0.5.1";
+       sha256 = "05rkpfrcyvynqifd6fnvmj3kcp5dfgf96fjygazx6jjrw538wnd9";
        libraryHaskellDepends = [ base derive-storable ];
        librarySystemDepends = [ glpk ];
        testHaskellDepends = [ base hspec ];
        description = "Low-level Haskell bindings to the GLPK library";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {inherit (pkgs) glpk;};
 
   "glpk-hs" = callPackage
@@ -187246,8 +187245,8 @@ self: {
      }:
      mkDerivation {
        pname = "math-programming";
-       version = "0.5.0";
-       sha256 = "00wivda5bi4aw3n9xqbxmdasq57l1fw1c2wi6ng99v6fjsidvlw0";
+       version = "0.5.1";
+       sha256 = "0lp1mjl3c01xmypcix0q8pa4id1acx418mc1vlj5hrprs30smin1";
        libraryHaskellDepends = [
          base containers exceptions mtl text transformers
        ];
@@ -187255,7 +187254,6 @@ self: {
        description = "A library for formulating and solving math programs";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "math-programming-glpk" = callPackage
@@ -187265,8 +187263,8 @@ self: {
      }:
      mkDerivation {
        pname = "math-programming-glpk";
-       version = "0.5.0";
-       sha256 = "0bkk83l29hra4z3n6k6176ccqjlp9m9cawgwdnyd0c23drdm1bq9";
+       version = "0.5.1";
+       sha256 = "0b7r81l1gc57kxbflp4189wx4mvyxf5lf86in6vw2n76qxz04fsq";
        libraryHaskellDepends = [
          base glpk-headers math-programming mtl text transformers unliftio
        ];
@@ -187286,8 +187284,8 @@ self: {
      }:
      mkDerivation {
        pname = "math-programming-tests";
-       version = "0.5.0";
-       sha256 = "0fa0sh5qdm8qgydrwww7i7dx12ddj816k3x1jd7byprf5gq73m5b";
+       version = "0.5.1";
+       sha256 = "0mfx6vs6nniprgdcpgnc2z7mpampyiqada6rsa5gkd3k8vwy6aa2";
        libraryHaskellDepends = [
          base containers hspec math-programming microlens microlens-mtl
          microlens-th mtl QuickCheck random text
