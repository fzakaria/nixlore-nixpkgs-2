From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mdbook: add changelog to meta
Date: Sun, 04 Dec 2022 09:07:58 +0000
Message-ID: <204423.patch.eae6f5a9e443@nixpkgs.nixlore.dev>
In-Reply-To: <204423@nixpkgs.nixlore.dev>
References: <204423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204423/commits/eae6f5a9e443286dfd35f39cfa88be8e2c5d5613
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook/default.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
index 1249084d4cfa..92fd2f1d8df3 100644
--- a/pkgs/tools/text/mdbook/default.nix
+++ b/pkgs/tools/text/mdbook/default.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, nix, rustPlatform, CoreServices }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, nix
+, rustPlatform
+, CoreServices
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "mdbook";
@@ -7,13 +13,15 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "mdBook";
-    rev = "v${version}";
-    sha256 = "sha256-/oCMqskEoHhXmJ0HZQwnPrt+LU8hfWbyo9sPy8F0zAk=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/oCMqskEoHhXmJ0HZQwnPrt+LU8hfWbyo9sPy8F0zAk=";
   };
 
-  cargoSha256 = "sha256-ew6UsiXHbH4exwq+VxZiw/lJmiAzbdPtOMXTISKAd1U=";
+  cargoHash = "sha256-ew6UsiXHbH4exwq+VxZiw/lJmiAzbdPtOMXTISKAd1U=";
 
-  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
+  buildInputs = lib.optionals stdenv.isDarwin [
+    CoreServices
+  ];
 
   # Tests rely on unset 'RUST_LOG' value to emit INFO messages.
   # 'RUST_LOG=' nixpkgs default enables warnings only and breaks tests.
@@ -30,7 +38,8 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Create books from MarkDown";
     homepage = "https://github.com/rust-lang/mdBook";
-    license = [ licenses.mpl20 ];
-    maintainers = [ maintainers.havvy ];
+    changelog = "https://github.com/rust-lang/mdBook/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [ mpl20 ];
+    maintainers = with maintainers; [ havvy ];
   };
 }
