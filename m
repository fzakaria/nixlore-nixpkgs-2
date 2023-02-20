From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-rust: fixup after https://github.com/NixOS/nixpkgs/pull/214126
Date: Mon, 20 Feb 2023 02:31:36 +0000
Message-ID: <217267.patch.7addad2d7c3b@nixpkgs.nixlore.dev>
In-Reply-To: <217267@nixpkgs.nixlore.dev>
References: <217267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217267/commits/7addad2d7c3b302beca4474a2902fb6b0ee2934e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when using rustPlatform.buildRustPackage instead of stdenv.mkDerivation,
cargoBuildFeatures is silently overridden by buildFeatures
---
 pkgs/tools/networking/shadowsocks-rust/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/shadowsocks-rust/default.nix b/pkgs/tools/networking/shadowsocks-rust/default.nix
index f478173123fa..0330e1cb7b5d 100644
--- a/pkgs/tools/networking/shadowsocks-rust/default.nix
+++ b/pkgs/tools/networking/shadowsocks-rust/default.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = lib.optionals stdenv.isLinux [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ Security CoreServices ];
 
-  cargoBuildFeatures = [
+  buildFeatures = [
     "trust-dns"
     "local-http-native-tls"
     "local-tunnel"
