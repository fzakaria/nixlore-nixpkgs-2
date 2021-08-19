From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitlbee-plugins: use runCommandLocal instead of mkDerivation
Date: Thu, 19 Aug 2021 22:51:05 +0000
Message-ID: <134899.patch.5324a863260b@nixpkgs.nixlore.dev>
In-Reply-To: <134899@nixpkgs.nixlore.dev>
References: <134899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134899/commits/5324a863260b5e70f191239ec92f2c598ec52210
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/bitlbee/plugins.nix    | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix b/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix
index ad68fcb4b79d..997882bbc8bb 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee/plugins.nix
@@ -1,20 +1,15 @@
-{ lib, stdenv, bitlbee }:
+{ lib, runCommandLocal, bitlbee }:
 
 with lib;
 
-plugins:
-
-stdenv.mkDerivation {
-  inherit bitlbee plugins;
-  name = "bitlbee-plugins";
+plugins: runCommandLocal "bitlbee-plugins" {
+  inherit plugins;
   buildInputs = [ bitlbee plugins ];
-  phases = [ "installPhase" ];
-  installPhase = ''
-    mkdir -p $out/lib/bitlbee
-    for plugin in $plugins; do
-      for thing in $(ls $plugin/lib/bitlbee); do
-        ln -s $plugin/lib/bitlbee/$thing $out/lib/bitlbee/
-      done
+} ''
+  mkdir -p $out/lib/bitlbee
+  for plugin in $plugins; do
+    for thing in $(ls $plugin/lib/bitlbee); do
+      ln -s $plugin/lib/bitlbee/$thing $out/lib/bitlbee/
     done
-  '';
-}
+  done
+''
