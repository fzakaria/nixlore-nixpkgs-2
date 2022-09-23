From: "Nils" <nils@nilsand.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: use makeBinaryWrapper instead of makeWrapper
Date: Fri, 23 Sep 2022 17:28:48 +0000
Message-ID: <192653.patch.485fe8e9ba48@nixpkgs.nixlore.dev>
In-Reply-To: <192653@nixpkgs.nixlore.dev>
References: <192653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192653/commits/485fe8e9ba483a9e5934d931f42de0d4e5eaeff9
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/rust-lang/rustup/issues/3072
---
 pkgs/development/tools/rust/rustup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 12e69bae20ba..d7c4aaa39eef 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -4,7 +4,7 @@
 , patchelf
 , fetchFromGitHub
 , rustPlatform
-, makeWrapper
+, makeBinaryWrapper
 , pkg-config
 , openssl
 , curl
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-FDVZn2PjqxovQmmandJICkidurhoXCAxo3bibuxQSMY=";
 
-  nativeBuildInputs = [ makeWrapper pkg-config ];
+  nativeBuildInputs = [ makeBinaryWrapper pkg-config ];
 
   buildInputs = [
     (curl.override { inherit openssl; })
