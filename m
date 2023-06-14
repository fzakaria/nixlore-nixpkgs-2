From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] rye: fix build
Date: Wed, 14 Jun 2023 23:33:48 +0000
Message-ID: <237849.patch.312d0b116261@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/312d0b11626150a6a301f0cf5bcc7576136f887c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rye/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
index 189158a0b066..cfb50d6f612f 100644
--- a/pkgs/development/tools/rye/default.nix
+++ b/pkgs/development/tools/rye/default.nix
@@ -6,6 +6,7 @@
 , pkg-config
 , stdenv
 , SystemConfiguration
+, zstd
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,8 +34,8 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     git
     openssl
-  ]
-  ++ lib.optional stdenv.isDarwin SystemConfiguration;
+    zstd
+  ] ++ lib.optional stdenv.isDarwin SystemConfiguration;
 
   nativeCheckInputs = [ git ];
 
