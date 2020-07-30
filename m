From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: init at 20200521
Date: Thu, 30 Jul 2020 21:35:58 +0000
Message-ID: <94254.c666719136@nixpkgs.nixlore.dev>
In-Reply-To: <94254@nixpkgs.nixlore.dev>
References: <94254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94254#issuecomment-666719136
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try
```patch
--- a/pkgs/applications/video/hdhomerun_config_gui/default.nix
+++ b/pkgs/applications/video/hdhomerun_config_gui/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, libhdhomerun, pkg-config, gnumake, gtk2 }:
+{ stdenv, fetchurl, libhdhomerun, pkg-config, gtk2 }:
 
 stdenv.mkDerivation rec {
   pname = "hdhomerun_config_gui";
@@ -9,18 +9,14 @@ stdenv.mkDerivation rec {
     sha256 = "1r1rwfgi714nwblyg8nqjzkpm4n2lg7kqqqas47hvbn5waimz1ja";
   };
 
-  buildInputs = [
-    pkg-config gnumake gtk2
-  ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gtk2 libhdhomerun ];
 
-  buildPhase = ''
-    ./configure
-    make
-  '';
+  configureFlags = [ "CPPFLAGS=-I${libhdhomerun}/include/hdhomerun" ];
+  makeFlags = [ "SUBDIRS=src" ];
 
   installPhase = ''
-    mkdir -p $out/usr/bin/
-    install -Dm 755 hdhomerun_config_gui $out/usr/bin/hdhomerun_config_gui
+    install -vDm755 src/hdhomerun_config_gui $out/usr/bin/hdhomerun_config_gui
   '';
 
   meta = with stdenv.lib; {
```
