From: "iliana etaoin" <iliana@buttslol.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pounce: also build notification binaries
Date: Mon, 26 Jun 2023 02:29:17 +0000
Message-ID: <239854.patch.d0baeaafc496@nixpkgs.nixlore.dev>
In-Reply-To: <239854@nixpkgs.nixlore.dev>
References: <239854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239854/commits/d0baeaafc4964f141d33c73b0500e4d0cc1757b1
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pounce/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
index 7ad43825b151..2afc3c3af497 100644
--- a/pkgs/servers/pounce/default.nix
+++ b/pkgs/servers/pounce/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, libressl, fetchzip, pkg-config, libxcrypt }:
+{ lib, stdenv, libressl, fetchzip, pkg-config, libxcrypt, curl, sqlite }:
 
 stdenv.mkDerivation rec {
   pname = "pounce";
@@ -9,10 +9,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-6PGiaU5sOwqO4V2PKJgIi3kI2jXsBOldEH51D7Sx9tg=";
   };
 
-  buildInputs = [ libressl libxcrypt ];
+  buildInputs = [ libressl libxcrypt curl sqlite ];
 
   nativeBuildInputs = [ pkg-config ];
 
+  configureFlags = [ "--enable-notify" "--enable-palaver" ];
+
   buildFlags = [ "all" ];
 
   makeFlags = [
