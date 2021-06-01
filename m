From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.minikerberos: 0.2.11 -> 0.2.14
Date: Tue, 01 Jun 2021 15:23:07 +0000
Message-ID: <125237.patch.bcc835feedbe@nixpkgs.nixlore.dev>
In-Reply-To: <125237@nixpkgs.nixlore.dev>
References: <125237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125237/commits/bcc835feedbeb42909c82e661f4cacba404fb002
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minikerberos/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/minikerberos/default.nix b/pkgs/development/python-modules/minikerberos/default.nix
index ee0812eacecc..d1e0616cfb68 100644
--- a/pkgs/development/python-modules/minikerberos/default.nix
+++ b/pkgs/development/python-modules/minikerberos/default.nix
@@ -3,24 +3,27 @@
 , asysocks
 , buildPythonPackage
 , fetchPypi
+, oscrypto
 }:
 
 buildPythonPackage rec {
   pname = "minikerberos";
-  version = "0.2.11";
+  version = "0.2.14";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-OC+Cnk47GFzK1QaDEDxntRVrakpFiBuNelM/R5t/AUY=";
+    sha256 = "sha256-MND7r4Gkx9RnEMgEl62QXFYr1NEloihQ2HeU9hyhsx8=";
   };
 
   propagatedBuildInputs = [
     asn1crypto
     asysocks
+    oscrypto
   ];
 
   # no tests are published: https://github.com/skelsec/minikerberos/pull/5
   doCheck = false;
+
   pythonImportsCheck = [ "minikerberos" ];
 
   meta = with lib; {
