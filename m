From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] ntl: remove unnecessary ? null from inputs
Date: Sun, 27 Nov 2022 21:24:10 +0000
Message-ID: <203342.patch.4df7f998e947@nixpkgs.nixlore.dev>
In-Reply-To: <203342@nixpkgs.nixlore.dev>
References: <203342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203342/commits/4df7f998e94751a4b52e6aaad20d7ef6cc5b87b1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ntl/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/ntl/default.nix b/pkgs/development/libraries/ntl/default.nix
index 9335bec35ce8..80655d531d0e 100644
--- a/pkgs/development/libraries/ntl/default.nix
+++ b/pkgs/development/libraries/ntl/default.nix
@@ -3,15 +3,13 @@
 , fetchurl
 , perl
 , gmp
-, gf2x ? null
+, gf2x
 # I asked the ntl maintainer weather or not to include gf2x by default:
 # > If I remember correctly, gf2x is now thread safe, so there's no reason not to use it.
 , withGf2x ? true
 , tune ? false # tune for current system; non reproducible and time consuming
 }:
 
-assert withGf2x -> gf2x != null;
-
 stdenv.mkDerivation rec {
   pname = "ntl";
   version = "11.5.1";
