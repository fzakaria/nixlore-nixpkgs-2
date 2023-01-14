From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libcotp: remove libbaseencode from buildInputs
Date: Sat, 14 Jan 2023 02:27:14 +0000
Message-ID: <210608.patch.24ad2752002b@nixpkgs.nixlore.dev>
In-Reply-To: <210608@nixpkgs.nixlore.dev>
References: <210608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210608/commits/24ad2752002b829a68b5e50067d30a7f0a26d57d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcotp 2.0 deprecated libbaseencode
---
 pkgs/development/libraries/libcotp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libcotp/default.nix b/pkgs/development/libraries/libcotp/default.nix
index 0644513e7927..4baa712b6803 100644
--- a/pkgs/development/libraries/libcotp/default.nix
+++ b/pkgs/development/libraries/libcotp/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, libgcrypt, libbaseencode }:
+{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, libgcrypt }:
 
 stdenv.mkDerivation rec {
   pname = "libcotp";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
       --replace "add_link_options(-Wl," "# add_link_options(-Wl,"
   '';
 
-  buildInputs = [ libbaseencode libgcrypt ];
+  buildInputs = [ libgcrypt ];
   nativeBuildInputs = [ cmake pkg-config ];
 
   meta = with lib; {
