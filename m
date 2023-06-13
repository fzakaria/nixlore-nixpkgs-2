From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] slipstream: remove wrapper
Date: Tue, 13 Jun 2023 23:17:23 +0000
Message-ID: <237651.patch.aacc904981c8@nixpkgs.nixlore.dev>
In-Reply-To: <237651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651/commits/aacc904981c803ae89d017ea1737a160932af9ef
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/slipstream/default.nix | 11 ++++++-----
 pkgs/tools/games/slipstream/wrapper.sh  | 11 -----------
 2 files changed, 6 insertions(+), 16 deletions(-)
 delete mode 100755 pkgs/tools/games/slipstream/wrapper.sh

diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
index c68f7dd94612..d55076bae65e 100644
--- a/pkgs/tools/games/slipstream/default.nix
+++ b/pkgs/tools/games/slipstream/default.nix
@@ -25,15 +25,16 @@ mavenWithJdk.buildMavenPackage rec {
     install -Dm644 target/ftl-mod-manager-${version}.jar $out/share/java
     install -Dm644 target/modman.jar $out/share/java
 
-    makeWrapper ${wrapper} $out/bin/${pname} \
-      --suffix PATH : ${lib.makeBinPath [ jdk ]} \
-      --set jar_file "$out/share/java/modman.jar"
+    makeWrapper ${jdk}/bin/java $out/bin/${pname} \
+      --run 'echo $XDG_DATA_HOME > $HOME/debug' \
+      --run '_dir="''${XDG_DATA_HOME:-$HOME/.local/share}/slipstream"' \
+      --run 'mkdir -p $_dir/{mods,backup}' \
+      --run 'cd $_dir' \
+      --append-flags "-jar $out/share/java/modman.jar"
 
     runHook postInstall
   '';
 
-  wrapper = ./wrapper.sh;
-
   meta = with lib; {
     description = "A mod manager for FTL: Faster Than Light";
     homepage = "https://github.com/Vhati/Slipstream-Mod-Manager";
diff --git a/pkgs/tools/games/slipstream/wrapper.sh b/pkgs/tools/games/slipstream/wrapper.sh
deleted file mode 100755
index a0887460b91b..000000000000
--- a/pkgs/tools/games/slipstream/wrapper.sh
+++ /dev/null
@@ -1,11 +0,0 @@
-#!/bin/sh
-
-_base="$HOME/.local/share/slipstream"
-
-mkdir -p "$_base"
-mkdir "$_base/mods" # FIX: slipstream needs mods dir to exist
-mkdir "$_base/backup"
-
-cd "$_base"
-
-java -jar "$jar_file"
