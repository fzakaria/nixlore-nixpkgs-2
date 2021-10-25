From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/35] openldap: use platform shared extensions
Date: Mon, 25 Oct 2021 13:44:49 +0000
Message-ID: <142860.patch.6b74702cf557@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/6b74702cf55711f2f4f065b35aec77e24461ca6c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openldap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index f9e2b3c0b3fc..4a5381ed1e76 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     make $installFlags install -C contrib/slapd-modules/passwd/sha2
     make $installFlags install -C contrib/slapd-modules/passwd/pbkdf2
     make $installFlags install-lib -C contrib/slapd-modules/passwd/argon2
-    chmod +x "$out"/lib/*.{so,dylib}
+    chmod +x "$out"/lib/*.${stdenv.hostPlatform.extensions.sharedLibrary}
   '';
 
   meta = with lib; {
