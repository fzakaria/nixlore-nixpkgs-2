From: "booklearner" <booklearner@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add rustup
Date: Wed, 18 May 2022 02:09:00 +0000
Message-ID: <173444.patch.99b9d3498e5e@nixpkgs.nixlore.dev>
In-Reply-To: <173444@nixpkgs.nixlore.dev>
References: <173444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173444/commits/99b9d3498e5ec9a2aebdb17243716643d8fddafd
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: booklearner <booklearner@proton.me>
---
 pkgs/development/web/spin-framework/default.nix | 10 ++++++----
 pkgs/top-level/all-packages.nix                 |  4 +++-
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/spin-framework/default.nix b/pkgs/development/web/spin-framework/default.nix
index 5726260ced91..d382d5422fdd 100644
--- a/pkgs/development/web/spin-framework/default.nix
+++ b/pkgs/development/web/spin-framework/default.nix
@@ -1,17 +1,19 @@
-{ rustPlatform, fetchFromGitHub, lib }:
+{ lib, rustPlatform, fetchFromGitHub, rustup, stdenv, Security }:
 
 rustPlatform.buildRustPackage rec {
   pname = "spin-framework";
-  version = "0.2.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "fermyon";
     repo = "spin";
     rev = "v${version}";
-    sha256 = "sha256-ilRjwBssSKwYEouhCxcryygzBDA+W1X9jGySAFL+EfU=";
+    sha256 = "sha256-TPcZu+jwop3XQzdX5ulqpcYTPNEfRzVo1R/WAyAeQms=";
   };
 
-  cargoSha256 = lib.fakeSha256;
+  buildInputs = [ rustup ] ++ lib.optional stdenv.isDarwin Security;
+
+  cargoSha256 = "sha256-taImQfb93PbQPnjhlhqzlvsSqvHy/VFfgU2qJaqbvRc=";
 
   meta = with lib; {
     description = "Spin is an open source framework for building and running fast, secure, and composable cloud microservices with WebAssembly";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe54b43db094..a440272f13ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16805,7 +16805,9 @@ with pkgs;
 
   spin = callPackage ../development/tools/analysis/spin { };
 
-  spin-framework = callPackage ../development/web/spin-framework { };
+  spin-framework = callPackage ../development/web/spin-framework {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   spirv-headers = callPackage ../development/libraries/spirv-headers { };
   spirv-tools = callPackage ../development/tools/spirv-tools { };
