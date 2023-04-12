From: "taylor1791" <taylor1791@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Wed, 12 Apr 2023 04:50:36 +0000
Message-ID: <224814.c1504615996@nixpkgs.nixlore.dev>
In-Reply-To: <224814@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#issuecomment-1504615996
X-GitHub-Login: taylor1791
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After noticing that aarch64-darwin and x86_64-darwin were failing, I tried to build this on  x86_64-darwin. After applying the following patch, it built! @waynevanson Can you apply this patch and see if that makes the last 2 checks pass?

```diff
diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
index 621e6411b83..f3cceec061e 100644
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ b/pkgs/development/tools/rust/cargo-lambda/default.nix
@@ -1,11 +1,13 @@
 { lib
 , cacert
+, curl
 , rustPlatform
 , fetchFromGitHub
 , makeWrapper
 , pkg-config
 , openssl
 , stdenv
+, CoreServices
 , Security
 , zig
 }:
@@ -32,7 +34,7 @@ rustPlatform.buildRustPackage rec {

   nativeBuildInputs = [ makeWrapper pkg-config ];

-  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security ];
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ curl CoreServices Security ];

   checkFlags = [
     # Disabled because they accesses the network.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7dc4ba4785..8de6f162e1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16074,7 +16074,7 @@ with pkgs;
   };
   cargo-insta = callPackage ../development/tools/rust/cargo-insta { };
   cargo-lambda = callPackage ../development/tools/rust/cargo-lambda {
-    inherit (darwin.apple_sdk.frameworks) Security;
+    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
   cargo-limit = callPackage ../development/tools/rust/cargo-limit { };
   cargo-make = callPackage ../development/tools/rust/cargo-make {
   ```
