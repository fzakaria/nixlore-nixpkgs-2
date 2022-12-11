From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pycares: add passthru.tests
Date: Sun, 11 Dec 2022 09:06:27 +0000
Message-ID: <205610.patch.2b1696598917@nixpkgs.nixlore.dev>
In-Reply-To: <205610@nixpkgs.nixlore.dev>
References: <205610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205610/commits/2b1696598917eef6d0e4d2f5467a9c208a6cacdd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycares/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pycares/default.nix b/pkgs/development/python-modules/pycares/default.nix
index 14345cfafcf3..84a7cbe1ba42 100644
--- a/pkgs/development/python-modules/pycares/default.nix
+++ b/pkgs/development/python-modules/pycares/default.nix
@@ -1,10 +1,12 @@
 { lib
+, aiodns
 , buildPythonPackage
 , c-ares
 , cffi
 , fetchPypi
 , idna
 , pythonOlder
+, tornado
 }:
 
 buildPythonPackage rec {
@@ -35,6 +37,10 @@ buildPythonPackage rec {
   # Requires network access
   doCheck = false;
 
+  passthru.tests = {
+    inherit aiodns tornado;
+  };
+
   pythonImportsCheck = [
     "pycares"
   ];
