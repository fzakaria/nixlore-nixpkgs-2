From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] xh: fix build
Date: Wed, 14 Jun 2023 23:33:53 +0000
Message-ID: <237849.patch.78c5de1c7baf@nixpkgs.nixlore.dev>
In-Reply-To: <237849@nixpkgs.nixlore.dev>
References: <237849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237849/commits/78c5de1c7bafece6025bd1aead8e8ee981f0feed
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/xh/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/xh/default.nix b/pkgs/tools/networking/xh/default.nix
index e2ca793384ab..fea4bdcd65e4 100644
--- a/pkgs/tools/networking/xh/default.nix
+++ b/pkgs/tools/networking/xh/default.nix
@@ -7,6 +7,7 @@
 , stdenv
 , Security
 , openssl
+, oniguruma
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -26,7 +27,9 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ installShellFiles pkg-config ];
 
-  buildInputs = lib.optionals withNativeTls
+  buildInputs = [
+    oniguruma
+  ] ++ lib.optionals withNativeTls
     (if stdenv.isDarwin then [ Security ] else [ openssl ]);
 
   postInstall = ''
