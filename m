From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radarr: add test passthru
Date: Sun, 29 Nov 2020 11:44:22 +0000
Message-ID: <105356.patch.58979d9c8ca3@nixpkgs.nixlore.dev>
In-Reply-To: <105356@nixpkgs.nixlore.dev>
References: <105356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105356/commits/58979d9c8ca3f604f827d360a313e3c9ab265521
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/radarr/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/radarr/default.nix b/pkgs/servers/radarr/default.nix
index 8b1f0ad2ca78..ab50556a4d3c 100644
--- a/pkgs/servers/radarr/default.nix
+++ b/pkgs/servers/radarr/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnetCorePackages, patchelf, openssl }:
+{ stdenv, fetchurl, mono, libmediainfo, sqlite, curl, makeWrapper, icu, dotnetCorePackages, patchelf, openssl, nixosTests }:
 
 stdenv.mkDerivation rec {
   pname = "radarr";
@@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
     patchelf --set-rpath ${icu}/lib $out/share/${pname}-${version}/System.Globalization.Native.so
   '';
 
+  passthru.tests = {
+    smoke-test = nixosTests.radarr;
+  };
+
   meta = with stdenv.lib; {
     description = "A Usenet/BitTorrent movie downloader";
     homepage = "https://radarr.video/";
