From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python39Packages.virtualenv-clone: update meta, remove test only depedencies
Date: Thu, 19 Aug 2021 20:48:40 +0000
Message-ID: <134878.patch.2f7071098251@nixpkgs.nixlore.dev>
In-Reply-To: <134878@nixpkgs.nixlore.dev>
References: <134878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134878/commits/2f7071098251cdad39872a4f949e0a1d6cdbb606
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/virtualenv-clone/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/virtualenv-clone/default.nix b/pkgs/development/python-modules/virtualenv-clone/default.nix
index d5f33d07614b..e49c35ebd8bb 100644
--- a/pkgs/development/python-modules/virtualenv-clone/default.nix
+++ b/pkgs/development/python-modules/virtualenv-clone/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pytest
 , virtualenv
 }:
 
@@ -14,16 +13,15 @@ buildPythonPackage rec {
     sha256 = "997c7d225eabc4d09e77672461f4bdf9f3a8ea9dc9e4a847b0e83dc8bad9573a";
   };
 
-  buildInputs = [ pytest ];
   propagatedBuildInputs = [ virtualenv ];
 
-  # needs tox to run the tests
+  # tests are not included in pypi tarball and no module to import
   doCheck = false;
 
   meta = with lib; {
     homepage = "https://github.com/edwardgeorge/virtualenv-clone";
     description = "Script to clone virtualenvs";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
-
 }
