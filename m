From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dogdns: install shell completions and man page
Date: Mon, 09 Nov 2020 09:23:15 +0000
Message-ID: <103192.patch.be1f5d268320@nixpkgs.nixlore.dev>
In-Reply-To: <103192@nixpkgs.nixlore.dev>
References: <103192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103192/commits/be1f5d2683206dcb8c5a8e799aaf546cc79d93cc
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dogdns/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dogdns/default.nix b/pkgs/tools/networking/dogdns/default.nix
index 2875f2025151..59516524c2d7 100644
--- a/pkgs/tools/networking/dogdns/default.nix
+++ b/pkgs/tools/networking/dogdns/default.nix
@@ -1,6 +1,8 @@
 { stdenv
 , fetchFromGitHub
 , rustPlatform
+, installShellFiles
+, pandoc
 , pkg-config
 , openssl
 }:
@@ -16,11 +18,18 @@ rustPlatform.buildRustPackage rec {
     sha256 = "088ib0sncv0vrvnqfvxf5zc79v7pnxd2cmgp4378r6pmgax9z9zy";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ installShellFiles pandoc pkg-config ];
   buildInputs = [ openssl ];
 
   cargoSha256 = "08scc6vh703245rg3xkffhalrk5pisd0wg54fd49d7gdbyjivgi6";
 
+  postInstall = ''
+    installShellCompletion completions/dog.{bash,fish,zsh}
+
+    pandoc --standalone -f markdown -t man -o man/dog.1 man/dog.1.md
+    installManPage man/dog.1
+  '';
+
   meta = with stdenv.lib; {
     description = "Command-line DNS client";
     homepage = "https://dns.lookup.dog";
