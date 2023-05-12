From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.bids-validator: add changelog to meta
Date: Fri, 12 May 2023 00:10:47 +0000
Message-ID: <231377.patch.b40d3f1e2e7d@nixpkgs.nixlore.dev>
In-Reply-To: <231377@nixpkgs.nixlore.dev>
References: <231377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231377/commits/b40d3f1e2e7d2107cfe7a128e7ddde9c1cf7f95b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bids-validator/default.nix         | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bids-validator/default.nix b/pkgs/development/python-modules/bids-validator/default.nix
index baa89ab4778e..59e534f79b73 100644
--- a/pkgs/development/python-modules/bids-validator/default.nix
+++ b/pkgs/development/python-modules/bids-validator/default.nix
@@ -1,11 +1,11 @@
-{ buildPythonPackage
-, lib
+{ lib
+, buildPythonPackage
 , fetchPypi
 }:
 
 buildPythonPackage rec {
-  version = "1.11.0";
   pname = "bids-validator";
+  version = "1.11.0";
 
   src = fetchPypi {
     inherit pname version;
@@ -15,11 +15,14 @@ buildPythonPackage rec {
   # needs packages which are not available in nixpkgs
   doCheck = false;
 
-  pythonImportsCheck = [ "bids_validator" ];
+  pythonImportsCheck = [
+    "bids_validator"
+  ];
 
   meta = with lib; {
     description = "Validator for the Brain Imaging Data Structure";
     homepage = "https://github.com/bids-standard/bids-validator";
+    changelog = "https://github.com/bids-standard/bids-validator/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ jonringer ];
   };
