From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ssl: 0.5.10 -> 0.5.11
Date: Thu, 28 Jul 2022 17:28:04 +0000
Message-ID: <182758.c1198434872@nixpkgs.nixlore.dev>
In-Reply-To: <182758@nixpkgs.nixlore.dev>
References: <182758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182758#issuecomment-1198434872
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
index 96b258a704d..ca31435c677 100644
--- a/pkgs/development/ocaml-modules/ssl/default.nix
+++ b/pkgs/development/ocaml-modules/ssl/default.nix
@@ -1,11 +1,10 @@
-{ alcotest
+{ lib
 , buildDunePackage
-, cacert
-, dune-configurator
 , fetchFromGitHub
-, lib
-, openssl
 , pkg-config
+, dune-configurator
+, openssl
+, alcotest
 }:
 
 buildDunePackage rec {
@@ -23,8 +22,12 @@ buildDunePackage rec {
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [ openssl ];
 
-  doCheck = false; # SSL: Certificate error: couldn't open certificate file
-  checkInputs = [ alcotest cacert ];
+  checkInputs = [ alcotest ];
+  
+  preCheck = ''
+    mkdir -p _build/default/tests/
+    cp tests/digicert_certificate.pem _build/default/tests/
+  '';
 
   meta = {
     homepage = "http://savonet.rastageeks.org/";
```

It's looking for the test certificate in `_build/default/tests/` but it's not copied there when the test is compiled
