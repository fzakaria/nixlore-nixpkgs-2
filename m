From: "David Armstrong Lewis" <david@armstronglewis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-watch: 7.6.1 to 7.8.0
Date: Tue, 27 Apr 2021 23:40:46 +0000
Message-ID: <120953.patch.4004a246c016@nixpkgs.nixlore.dev>
In-Reply-To: <120953@nixpkgs.nixlore.dev>
References: <120953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120953/commits/4004a246c016e14f17d79895514fbea72cc4f5e1
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- tests have been fixed upstream: https://github.com/passcod/cargo-watch/issues/170
---
 pkgs/development/tools/rust/cargo-watch/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-watch/default.nix b/pkgs/development/tools/rust/cargo-watch/default.nix
index 43f13b2e9955..a27e06a3553f 100644
--- a/pkgs/development/tools/rust/cargo-watch/default.nix
+++ b/pkgs/development/tools/rust/cargo-watch/default.nix
@@ -1,19 +1,22 @@
-{ stdenv, lib, rustPlatform, fetchFromGitHub, CoreServices, rust }:
+{ stdenv, lib, rustPlatform, fetchFromGitHub, CoreServices, libiconv, rust }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-watch";
-  version = "7.6.1";
+  version = "7.8.0";
 
   src = fetchFromGitHub {
     owner = "passcod";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-vjX8xfwv/DOogji+OQCB9l5ebGBNoLW722TGpZ5Wg80=";
+    sha256 = "1g24msswk03w1m4hf73v09nf1m4sx3ym8jzf0c685bip530l3db5";
   };
 
-  cargoSha256 = "sha256-ku+tI0DIofV0EZ413sPjbJDUSqwTxiT8NWBeURrJW1k=";
+  cargoSha256 = "1w16xfavdfkz0rgddhpmb0ml17s4zh4mcvlldf5gqsz54by25ap9";
 
-  buildInputs = lib.optional stdenv.isDarwin CoreServices;
+  buildInputs = lib.optionals stdenv.isDarwin [
+    CoreServices
+    libiconv
+  ];
 
   # `test with_cargo` tries to call cargo-watch as a cargo subcommand
   # (calling cargo-watch with command `cargo watch`)
