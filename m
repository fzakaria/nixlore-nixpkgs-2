From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] weather: cleanups
Date: Tue, 22 Sep 2020 05:47:30 +0000
Message-ID: <98442.patch.53c78da3b760@nixpkgs.nixlore.dev>
In-Reply-To: <98442@nixpkgs.nixlore.dev>
References: <98442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98442/commits/53c78da3b760cd7ba3c1fae579c99673145bc436
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/weather/default.nix | 31 +++++++++++++---------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/weather/default.nix b/pkgs/applications/misc/weather/default.nix
index 69a32430f966..454831a391d1 100644
--- a/pkgs/applications/misc/weather/default.nix
+++ b/pkgs/applications/misc/weather/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pythonPackages }:
+{ stdenv, fetchurl, pythonPackages, installShellFiles }:
 
 stdenv.mkDerivation rec {
   version = "2.4.1";
@@ -9,26 +9,33 @@ stdenv.mkDerivation rec {
     sha256 = "0nf680dl7a2vlgavdhj6ljq8a7lkhvr6zghkpzad53vmilxsndys";
   };
 
-  nativeBuildInputs = [ pythonPackages.wrapPython ];
+  nativeBuildInputs = [
+    installShellFiles
+    pythonPackages.wrapPython
+  ];
 
-  buildInputs = [ pythonPackages.python ];
-
-  phases = [ "unpackPhase" "installPhase" ];
+  dontConfigure = true;
+  dontBuild = true;
 
+  # Upstream doesn't provide a setup.py or alike, so we follow:
+  # http://fungi.yuggoth.org/weather/doc/install.rst#id3
   installPhase = ''
     site_packages=$out/${pythonPackages.python.sitePackages}
-    mkdir -p $out/{share/{man,weather-util},bin,etc} $site_packages
-    cp weather $out/bin/
-    cp weather.py $site_packages/
-    chmod +x $out/bin/weather
-    cp airports overrides.{conf,log} places slist stations zctas zlist zones $out/share/weather-util/
-    cp weatherrc $out/etc
-    cp weather.1 weatherrc.5 $out/share/man/
+    install -Dt $out/bin -m 755 weather
+    install -Dt $site_packages weather.py
+    install -Dt $out/share/weather-util \
+      airports overrides.{conf,log} places slist stations \
+      zctas zlist zones
+    install -Dt $out/etc weatherrc
+
     sed -i \
       -e "s|/etc|$out/etc|g" \
       -e "s|else: default_setpath = \".:~/.weather|&:$out/share/weather-util|" \
       $site_packages/weather.py
+
     wrapPythonPrograms
+
+    installManPage weather.1 weatherrc.5
   '';
 
   meta = with stdenv.lib; {
