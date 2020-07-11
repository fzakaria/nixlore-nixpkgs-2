From: =?utf-8?q?Jos=C3=A9_Albornoz?= <jojo@eljojo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 100600401 -> 100700571
Date: Sat, 11 Jul 2020 16:52:09 +0000
Message-ID: <92945.patch.215210417ad8@nixpkgs.nixlore.dev>
In-Reply-To: <92945@nixpkgs.nixlore.dev>
References: <92945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92945/commits/215210417ad8d75237376b5c4ca84f8b9275d18f
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mono was removed, since Roon ships its own.
Zlib was added, since the newest version seems to need it.
More context: https://community.roonlabs.com/t/roon-core-build-571-wont-boot-on-nixos-vm-linux/111217
---
 pkgs/servers/roon-server/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
index a5924e37331d..bed9c2f2be36 100644
--- a/pkgs/servers/roon-server/default.nix
+++ b/pkgs/servers/roon-server/default.nix
@@ -1,13 +1,13 @@
-{ alsaLib, alsaUtils, cifs-utils, fetchurl, ffmpeg_3, libav, mono, stdenv }:
+{ alsaLib, alsaUtils, cifs-utils, fetchurl, ffmpeg_3, libav, zlib, stdenv }:
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
   name = "roon-server";
-  version = "100600401";
+  version = "100700571";
 
   src = fetchurl {
     url = "http://download.roonlabs.com/updates/stable/RoonServer_linuxx64_${version}.tar.bz2";
-    sha256 = "121mmdh35q4bpgsqhcps6a6q1f4ld9v4hq9gp181bf2n779pk8sh";
+    sha256 = "191vlzf10ypkk1prp6x2rszlmsihdwpd3wvgf2jg6ckwyxy2hc6k";
   };
 
   installPhase = ''
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     sed -i '/ln -sf/ d' Server/RoonServer
     mkdir -p $out/opt
     mv * $out/opt
+    ln -s ${zlib}/lib/libz.so.1 $out/opt/RoonMono/lib/libz.so.1
     ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RoonServer
     ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RoonAppliance
     ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RAATServer
