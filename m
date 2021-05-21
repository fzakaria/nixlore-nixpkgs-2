From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustup: fix darwin build
Date: Fri, 21 May 2021 00:40:37 +0000
Message-ID: <123849.patch.032150c152a1@nixpkgs.nixlore.dev>
In-Reply-To: <123849@nixpkgs.nixlore.dev>
References: <123849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123849/commits/032150c152a1e0f4652b10e4e8afcf555aa70488
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rustup/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index b6788a1f37ac..bc3de3b8df2a 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -10,6 +10,8 @@
 , zlib
 , Security
 , CoreServices
+, libiconv
+, xz
 }:
 
 let
@@ -36,7 +38,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     curl
     zlib
-  ] ++ lib.optionals stdenv.isDarwin [ CoreServices Security ];
+  ] ++ lib.optionals stdenv.isDarwin [ CoreServices Security libiconv xz ];
 
   cargoBuildFlags = [ "--features no-self-update" ];
 
