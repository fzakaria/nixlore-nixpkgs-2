From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elm-test-rs: init at 2.0
Date: Wed, 08 Dec 2021 16:33:21 +0000
Message-ID: <149586.rc765030282@nixpkgs.nixlore.dev>
In-Reply-To: <149586.rc765019904@nixpkgs.nixlore.dev>
References: <149586@nixpkgs.nixlore.dev> <149586.rc765019904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149586#discussion_r765030282
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-test-rs.nix b/pkgs/development/compilers/elm/packages/elm-test-rs.nix
> @@ -0,0 +1,18 @@
> [...]
> +  version = "2.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mpizenberg/elm-test-rs/archive/v${version}.tar.gz";
> +    sha256 = "sha256:1manr42w613r9vyji7pxx5gb08jcgkdxv29qqylrqlwxa8d5dcid";
> +  };
> +
> +  buildInputs = [ curl openssl ] ++ lib.optionals stdenv.isDarwin [ Security darwin.apple_sdk.frameworks.CoreServices ];

from my shell:
```
marek@nixos-mainframe λ ~/Projects/nixpkgs (nixpkgs-review/1●)   
❯❯❯ <pkgs/development/compilers/elm/packages/elm-test-rs.nix | grep curl

marek@nixos-mainframe λ ~/Projects/nixpkgs (nixpkgs-review/1●)   
❯❯❯ nix-build -A elmPackages.elm-test-rs
/nix/store/x4zi2khnwsix4l49d4hdn3hxzjn9z51q-elm-test-rs-2.0

marek@nixos-mainframe λ ~/Projects/nixpkgs (nixpkgs-review/1●)   
❯❯❯ ./result/bin/elm-test-rs --version
elm-test-rs 2.0.0
```
this is the patch:
```diff
diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 8b840f8945f..a4b0d12fd8b 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -113,7 +113,7 @@ let
     };
 
     elm-test-rs = import ./packages/elm-test-rs.nix {
-      inherit curl lib rustPlatform fetchurl openssl stdenv Security darwin;
+      inherit lib rustPlatform fetchurl openssl stdenv Security darwin;
     } // {
       meta = with lib; {
         description = "Fast and portable executable to run your Elm tests";
diff --git a/pkgs/development/compilers/elm/packages/elm-test-rs.nix b/pkgs/development/compilers/elm/packages/elm-test-rs.nix
index de06a1f4acd..a482809ab50 100644
--- a/pkgs/development/compilers/elm/packages/elm-test-rs.nix
+++ b/pkgs/development/compilers/elm/packages/elm-test-rs.nix
@@ -1,4 +1,4 @@
-{ lib, curl, rustPlatform, fetchurl, openssl, stdenv, Security, darwin }:
+{ lib, rustPlatform, fetchurl, openssl, stdenv, Security, darwin }:
 rustPlatform.buildRustPackage rec {
   pname = "elm-test-rs";
   version = "2.0";
@@ -8,7 +8,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "sha256:1manr42w613r9vyji7pxx5gb08jcgkdxv29qqylrqlwxa8d5dcid";
   };
 
-  buildInputs = [ curl openssl ] ++ lib.optionals stdenv.isDarwin [ Security darwin.apple_sdk.frameworks.CoreServices ];
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security darwin.apple_sdk.frameworks.CoreServices ];
 
   cargoSha256 = "sha256:1dpdlzv96kpc25yf5jgsz9qldghyw35x382qpxhkadkn5dryzjvd";
   verifyCargoDeps = true;

```
Does it make sense or did I miss something?
