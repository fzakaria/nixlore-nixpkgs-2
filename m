From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perseus-cli: 0.3.0 -> 0.3.1
Date: Mon, 03 Jan 2022 03:50:22 +0000
Message-ID: <153290.c1003854608@nixpkgs.nixlore.dev>
In-Reply-To: <153290@nixpkgs.nixlore.dev>
References: <153290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153290#issuecomment-1003854608
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can fix the darwin build.

```patch
diff --git a/pkgs/development/tools/perseus-cli/default.nix b/pkgs/development/tools/perseus-cli/default.nix
index 33960b3dc31b6..b56daaf005921 100644
--- a/pkgs/development/tools/perseus-cli/default.nix
+++ b/pkgs/development/tools/perseus-cli/default.nix
@@ -1,4 +1,4 @@
-{ lib, rustPlatform, fetchCrate, makeWrapper, wasm-pack }:
+{ lib, stdenv, rustPlatform, fetchCrate, makeWrapper, wasm-pack, CoreServices }:
 
 rustPlatform.buildRustPackage rec {
   pname = "perseus-cli";
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
+
   postInstall = ''
     wrapProgram $out/bin/perseus \
       --prefix PATH : "${lib.makeBinPath [ wasm-pack ]}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9e5be50243c4..1b7ee63f68c7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -519,7 +519,9 @@ with pkgs;
 
   packr = callPackage ../development/libraries/packr { };
 
-  perseus-cli = callPackage ../development/tools/perseus-cli { };
+  perseus-cli = callPackage ../development/tools/perseus-cli {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
 
   pet = callPackage ../development/tools/pet { };
```
