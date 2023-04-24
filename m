From: "Kelvin John Falk Szolnoky" <me@kelszo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gensim: 4.3.0 -> 4.3.1
Date: Mon, 24 Apr 2023 11:32:17 +0000
Message-ID: <227943.patch.ec03d863254b@nixpkgs.nixlore.dev>
In-Reply-To: <227943@nixpkgs.nixlore.dev>
References: <227943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227943/commits/ec03d863254bde031d6f41f19fd115aa8ae31b9f
X-GitHub-Login: kelszo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gensim/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index 183454dac89d..5425174d9c63 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -6,7 +6,6 @@
 , numpy
 , scipy
 , smart-open
-, testfixtures
 , pyemd
 , pytestCheckHook
 , pythonOlder
@@ -14,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "gensim";
-  version = "4.3.0";
+  version = "4.3.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ZL1+ximQIVh4gi6LJWnRg1BU9WzfU2AN3+mSfjHztI0=";
+    hash = "sha256-i18RwOalMICGtI6PaEEiOk+ho31RNoRhK37oVLUzAV8=";
   };
 
   nativeBuildInputs = [
@@ -56,8 +55,5 @@ buildPythonPackage rec {
     homepage = "https://radimrehurek.com/gensim/";
     license = licenses.lgpl21Only;
     maintainers = with maintainers; [ jyp ];
-    # python310 errors as: No matching distribution found for FuzzyTM>=0.4.0
-    # python311 errors as: longintrepr.h: No such file or directory
-    broken = true; # At 2023-02-05
   };
 }
