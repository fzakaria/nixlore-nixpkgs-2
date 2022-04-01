From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cloudflare: disable on older Python releases
Date: Fri, 01 Apr 2022 04:33:31 +0000
Message-ID: <166760.patch.b85bfe9989ab@nixpkgs.nixlore.dev>
In-Reply-To: <166760@nixpkgs.nixlore.dev>
References: <166760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166760/commits/b85bfe9989ab44301d93d3eaecc090bc669c6a7c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cloudflare/default.nix           | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index faeb5b511451..b4ceb96ebb55 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -7,15 +7,19 @@
 , future
 , pyyaml
 , jsonlines
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "cloudflare";
   version = "2.9.8";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-rIIzwsGQidTRqE0eba7X/xicsMtWPxZ2PCGr6OUy+7U=";
+    hash = "sha256-rIIzwsGQidTRqE0eba7X/xicsMtWPxZ2PCGr6OUy+7U=";
   };
 
   propagatedBuildInputs = [
@@ -29,12 +33,15 @@ buildPythonPackage rec {
 
   # no tests associated with package
   doCheck = false;
-  pythonImportsCheck = [ "CloudFlare" ];
+
+  pythonImportsCheck = [
+    "CloudFlare"
+  ];
 
   meta = with lib; {
     description = "Python wrapper for the Cloudflare v4 API";
     homepage = "https://github.com/cloudflare/python-cloudflare";
     license = licenses.mit;
-    maintainers = [ maintainers.costrouc ];
+    maintainers = with maintainers; [ costrouc ];
   };
 }
