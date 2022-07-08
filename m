From: "IceCodeNew" <32576256+IceCodeNew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openssl_3: Support disabling deprecated functions
Date: Fri, 08 Jul 2022 02:46:31 +0000
Message-ID: <180611.patch.5f30b73b5a8b@nixpkgs.nixlore.dev>
In-Reply-To: <180611@nixpkgs.nixlore.dev>
References: <180611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180611/commits/5f30b73b5a8b180976c888db44b9b9284c4500da
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 8d24f09b948a..3f92d4e71df2 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -138,7 +138,6 @@ let
       # KTLS should work on FreeBSD 13+ as well, so we could enable it if someone tests it.
       ++ lib.optional (lib.versionAtLeast version "3.0.0" && enableKTLS) "enable-ktls"
       ++ lib.optional (lib.versionAtLeast version "1.1.1" && stdenv.hostPlatform.isAarch64) "no-afalgeng"
-      ++ lib.optional (lib.versionAtLeast version "1.1.1" && disableDeprecated) "no-deprecated"
       # OpenSSL needs a specific `no-shared` configure flag.
       # See https://wiki.openssl.org/index.php/Compilation_and_Installation#Configure_Options
       # for a comprehensive list of configuration options.
@@ -148,6 +147,7 @@ let
       # trying to build binaries statically.
       ++ lib.optional static "no-ct"
       ++ lib.optional withZlib "zlib"
+      ++ lib.optional disableDeprecated "no-deprecated"
       ;
 
     makeFlags = [
