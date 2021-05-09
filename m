From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyjwt: disable failing test for 1.7.1
Date: Sun, 09 May 2021 19:35:00 +0000
Message-ID: <122380.patch.b56bd9afccf6@nixpkgs.nixlore.dev>
In-Reply-To: <122380@nixpkgs.nixlore.dev>
References: <122380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122380/commits/b56bd9afccf63152eb59f891863458049aa4a8e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjwt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index 4617869988f6..104dadbd3966 100644
--- a/pkgs/development/python-modules/pyjwt/default.nix
+++ b/pkgs/development/python-modules/pyjwt/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = lib.optionals (lib.versionOlder version "2.0") [
+    # ecdsa changed internal behavior, required if one does 1.7.1 overriding
+    "ec_verify_should_return_false_if_signature_invalid"
+  ];
+
   pythonImportsCheck = [ "jwt" ];
 
   meta = with lib; {
