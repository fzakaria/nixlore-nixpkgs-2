From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] Switch from let in to rec
Date: Fri, 30 Jul 2021 15:26:04 +0000
Message-ID: <132082.patch.55a619461421@nixpkgs.nixlore.dev>
In-Reply-To: <132082@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082/commits/55a619461421f042706b84092995dac9e19f48bc
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nordvpn/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
index 627674125f3d..6335c35f7ece 100644
--- a/pkgs/tools/networking/nordvpn/default.nix
+++ b/pkgs/tools/networking/nordvpn/default.nix
@@ -1,10 +1,8 @@
 { stdenv, lib, fetchurl, openvpn, libxml2, autoPatchelfHook, dpkg }:
 
-let
-  version = "3.10.0-1";
-in stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "nordvpn";
-  inherit version;
+  version = "3.10.0-1";
 
   src = fetchurl {
     url = "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_${version}_amd64.deb";
