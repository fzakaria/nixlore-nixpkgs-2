From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove stdenv and add lib
Date: Wed, 30 Jun 2021 17:58:08 +0000
Message-ID: <128798.patch.e1415324418b@nixpkgs.nixlore.dev>
In-Reply-To: <128798@nixpkgs.nixlore.dev>
References: <128798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128798/commits/e1415324418b1085797fbf56c62926f471a16742
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/checkra1n/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/checkra1n/default.nix b/pkgs/development/mobile/checkra1n/default.nix
index 3d85184f87b3..439b28d71e05 100644
--- a/pkgs/development/mobile/checkra1n/default.nix
+++ b/pkgs/development/mobile/checkra1n/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ lib, fetchurl }:
 
 stdenv.mkDerivation rec {
   pname = "checkra1n";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     install -m755 $src $out/bin/${pname}
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Jailbreak for iPhone 5s though iPhone X, iOS 12.0 and up";
     homepage = "https://checkra.in/";
     license = licenses.unfreeRedistributable;
