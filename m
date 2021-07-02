From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.discogs_client: 2.3.0 -> 2.3.12
Date: Fri, 02 Jul 2021 20:01:06 +0000
Message-ID: <129027.patch.02de971fc24a@nixpkgs.nixlore.dev>
In-Reply-To: <129027@nixpkgs.nixlore.dev>
References: <129027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129027/commits/02de971fc24ad37eef13a914112cb5addf63381e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/discogs_client/default.nix | 37 +++++++++++++++----
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/discogs_client/default.nix b/pkgs/development/python-modules/discogs_client/default.nix
index e522ac4b6c9d..e47922f9577a 100644
--- a/pkgs/development/python-modules/discogs_client/default.nix
+++ b/pkgs/development/python-modules/discogs_client/default.nix
@@ -1,19 +1,40 @@
-{ lib, buildPythonPackage, fetchPypi, requests, oauthlib }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, requests
+, oauthlib
+, python-dateutil
+, pytestCheckHook
+}:
 
 buildPythonPackage rec {
   pname = "discogs-client";
-  version = "2.3.0";
+  version = "2.3.12";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "cc979fcbb5283f74d388c7111c8ed6bef920b01614a014d6b1c5d6fbb554bfc3";
+
+  src = fetchFromGitHub {
+    owner = "joalla";
+    repo = "discogs_client";
+    rev = "v${version}";
+    sha256 = "0y553x8rkgmqqg980n62pwdxbp75xalkhlb6k5g0cms42ggy5fsc";
   };
 
-  propagatedBuildInputs = [ requests oauthlib ];
+  propagatedBuildInputs = [
+    requests
+    oauthlib
+    python-dateutil
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "discogs_client" ];
 
   meta = with lib; {
-    description = "Official Python API client for Discogs";
+    description = "Unofficial Python API client for Discogs";
+    homepage = "https://github.com/joalla/discogs_client";
     license = licenses.bsd2;
-    homepage = "https://github.com/discogs/discogs_client";
+    maintainers = with maintainers; [ fab ];
   };
 }
