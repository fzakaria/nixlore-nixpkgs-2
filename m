From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-rust: Enable optional features
Date: Mon, 07 Mar 2022 15:49:10 +0000
Message-ID: <163168.patch.90124307e765@nixpkgs.nixlore.dev>
In-Reply-To: <163168@nixpkgs.nixlore.dev>
References: <163168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163168/commits/90124307e7654066fe652fb7e2940d9bcc446649
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This features will make it possible to setup transparent proxy on Linux
and macOS.
---
 pkgs/tools/networking/shadowsocks-rust/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/shadowsocks-rust/default.nix b/pkgs/tools/networking/shadowsocks-rust/default.nix
index 31ff649e5fc7..7d06c4ac51c9 100644
--- a/pkgs/tools/networking/shadowsocks-rust/default.nix
+++ b/pkgs/tools/networking/shadowsocks-rust/default.nix
@@ -17,6 +17,10 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ CoreServices libiconv ];
 
+  cargoBuildFlags = [
+    "--features=aead-cipher-extra,local-dns,local-http-native-tls,local-redir,local-tun"
+  ];
+
   # all of these rely on connecting to www.example.com:80
   checkFlags = [
     "--skip=http_proxy"
