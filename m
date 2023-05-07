From: "Keito Kajitani" <ijaketak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thc-hydra: Add freerdp dependency
Date: Sun, 07 May 2023 01:38:13 +0000
Message-ID: <230431.patch.5ab248b42096@nixpkgs.nixlore.dev>
In-Reply-To: <230431@nixpkgs.nixlore.dev>
References: <230431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230431/commits/5ab248b42096c3a8f1e7ea2aee2d145a52ccc1d1
X-GitHub-Login: ijaketak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/thc-hydra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/thc-hydra/default.nix b/pkgs/tools/security/thc-hydra/default.nix
index 63df6a144bc1..2e393d2a85ab 100644
--- a/pkgs/tools/security/thc-hydra/default.nix
+++ b/pkgs/tools/security/thc-hydra/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchFromGitHub, zlib, openssl, ncurses, libidn, pcre, libssh, libmysqlclient, postgresql
-, withGUI ? false, makeWrapper, pkg-config, gtk2 }:
+, withGUI ? false, makeWrapper, pkg-config, gtk2, freerdp }:
 
 stdenv.mkDerivation rec {
   pname = "thc-hydra";
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = lib.optionals withGUI [ pkg-config makeWrapper ];
 
   buildInputs = [
-    zlib openssl ncurses libidn pcre libssh libmysqlclient postgresql
+    zlib openssl ncurses libidn pcre libssh libmysqlclient postgresql freerdp
   ] ++ lib.optional withGUI gtk2;
 
   enableParallelBuilding = true;
