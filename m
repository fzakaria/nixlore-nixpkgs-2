From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: fixup build on *-darwin
Date: Thu, 20 Oct 2022 08:11:39 +0000
Message-ID: <196893.patch.b8dfd961548f@nixpkgs.nixlore.dev>
In-Reply-To: <196893@nixpkgs.nixlore.dev>
References: <196893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196893/commits/b8dfd961548f17d988dba704acb19fe70b3b0d25
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/195641103

This essentially partially reverts dd331ad1677.
I don't expect issues, as libxcrypt it meant to replace parts dropped
from glibc which's never been used on *-darwin anyway.
---
 pkgs/development/libraries/openldap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
index 64b6c8c23445..97a84356f818 100644
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -43,8 +43,8 @@ stdenv.mkDerivation rec {
     libsodium
     libtool
     openssl
-    libxcrypt
   ] ++ lib.optionals (stdenv.isLinux) [
+    libxcrypt # causes linking issues on *-darwin
     systemdMinimal
   ];
 
