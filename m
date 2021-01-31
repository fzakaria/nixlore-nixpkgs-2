From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nss: remove usage of stdenv.lib
Date: Sun, 31 Jan 2021 16:45:25 +0000
Message-ID: <111481.patch.9fc898d62500@nixpkgs.nixlore.dev>
In-Reply-To: <111481@nixpkgs.nixlore.dev>
References: <111481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111481/commits/9fc898d62500f62c66f56d82f6be5146c139b083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
index aa691092f85c..7b02e3497f0a 100644
--- a/pkgs/development/libraries/nss/default.nix
+++ b/pkgs/development/libraries/nss/default.nix
@@ -142,7 +142,7 @@ in stdenv.mkDerivation rec {
     chmod 0755 $out/bin/nss-config
   '';
 
-  postInstall = stdenv.lib.optionalString useP11kit ''
+  postInstall = lib.optionalString useP11kit ''
     # Replace built-in trust with p11-kit connection
     ln -sf ${p11-kit}/lib/pkcs11/p11-kit-trust.so $out/lib/libnssckbi.so
   '';
