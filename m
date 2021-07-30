From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] Fixed openvpn ref error
Date: Fri, 30 Jul 2021 15:25:59 +0000
Message-ID: <132082.patch.ac04b4cc45bc@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/ac04b4cc45bcf8d47ba102a80c643958f6ad9387
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nordvpn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
index 735ddb3b6385..328af97ba7e5 100644
--- a/pkgs/tools/networking/nordvpn/default.nix
+++ b/pkgs/tools/networking/nordvpn/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, libxml2, autoPatchelfHook, dpkg }:
+{ stdenv, lib, fetchurl, openvpn, libxml2, autoPatchelfHook, dpkg }:
 
 let
   version = "3.10.0-1";
@@ -25,7 +25,7 @@ in stdenv.mkDerivation {
     mv $out/sbin/nordvpnd $out/bin/
     rm -r $out/sbin
     rm $out/var/lib/nordvpn/openvpn
-    ln -s ${pkgs.openvpn}/bin/openvpn $out/var/lib/nordvpn/openvpn
+    ln -s ${openvpn}/bin/openvpn $out/var/lib/nordvpn/openvpn
   '';
 
   meta = with lib; {
