From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moto: Move tests into passthru.tests
Date: Mon, 02 Jan 2023 16:10:53 +0000
Message-ID: <208771.patch.d0b0c154f4c5@nixpkgs.nixlore.dev>
In-Reply-To: <208771@nixpkgs.nixlore.dev>
References: <208771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208771/commits/d0b0c154f4c5565837c6340d39ab6843cad82754
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moto/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
index ad8b8c13a692..e881d781cae1 100644
--- a/pkgs/development/python-modules/moto/default.nix
+++ b/pkgs/development/python-modules/moto/default.nix
@@ -35,7 +35,7 @@
 , sure
 }:
 
-buildPythonPackage rec {
+let moto = buildPythonPackage rec {
   pname = "moto";
   version = "4.0.3";
   format = "setuptools";
@@ -77,6 +77,8 @@ buildPythonPackage rec {
     xmltodict
   ];
 
+  doCheck = false; # tests take very long, therefore moved into passthru.tests
+
   checkInputs = [
     freezegun
     pytestCheckHook
@@ -149,10 +151,15 @@ buildPythonPackage rec {
     "test_s3_server_post_to_bucket_redirect"
   ];
 
+  passthru.tests = {
+    check = moto.overridePythonAttrs (_: { doCheck = true; });
+  };
+
   meta = with lib; {
     description = "Allows your tests to easily mock out AWS Services";
     homepage = "https://github.com/spulec/moto";
     license = licenses.asl20;
     maintainers = [ ];
   };
-}
+};
+in moto
