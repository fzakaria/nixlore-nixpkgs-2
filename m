From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.limnoria: disable on older Python releleases
Date: Sun, 02 Jan 2022 11:45:29 +0000
Message-ID: <153197.patch.e5301ae0e584@nixpkgs.nixlore.dev>
In-Reply-To: <153197@nixpkgs.nixlore.dev>
References: <153197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153197/commits/e5301ae0e584ee3895702841c9442665d33a9bae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/limnoria/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 676c69f9a564..fad21d30ee5e 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -1,14 +1,15 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPy27
+, pythonOlder
 , git
 }:
 
 buildPythonPackage rec {
   pname = "limnoria";
   version = "2022.1.1";
-  disabled = isPy27; # abandoned upstream
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
@@ -18,6 +19,7 @@ buildPythonPackage rec {
   postPatch = ''
     sed -i 's/version=version/version="${version}"/' setup.py
   '';
+ 
   buildInputs = [ git ];
 
   # cannot be imported
@@ -29,5 +31,4 @@ buildPythonPackage rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ goibhniu ];
   };
-
 }
