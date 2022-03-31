From: "Klaymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Change file names & description
Date: Thu, 31 Mar 2022 03:31:14 +0000
Message-ID: <166525.patch.1d5171fecb28@nixpkgs.nixlore.dev>
In-Reply-To: <166525@nixpkgs.nixlore.dev>
References: <166525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166525/commits/1d5171fecb286920c548b072d7b82434239d80c7
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-fabric-servers/default.nix    |  4 ++--
 pkgs/games/minecraft-fabric-servers/derivation.nix | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/minecraft-fabric-servers/default.nix b/pkgs/games/minecraft-fabric-servers/default.nix
index 4c1df39fea3c..a474e5ea8b48 100644
--- a/pkgs/games/minecraft-fabric-servers/default.nix
+++ b/pkgs/games/minecraft-fabric-servers/default.nix
@@ -10,7 +10,7 @@ let
 
   packages = lib.mapAttrs'
     (version: value: {
-      name = "vanilla-${escapeVersion version}";
+      name = "fabric-${escapeVersion version}";
       value = callPackage ./derivation.nix {
         inherit (value) version url sha256;
         jre_headless = getJavaVersion (if value.javaVersion == null then 8 else value.javaVersion); # versions <= 1.6 will default to 8
@@ -20,6 +20,6 @@ let
 in
 lib.recurseIntoAttrs (
   packages // {
-    vanilla = builtins.getAttr "vanilla-${escapeVersion latestVersion}" packages;
+    fabric = builtins.getAttr "fabric-${escapeVersion latestVersion}" packages;
   }
 )
diff --git a/pkgs/games/minecraft-fabric-servers/derivation.nix b/pkgs/games/minecraft-fabric-servers/derivation.nix
index 042082959b78..a929e8e40aa5 100644
--- a/pkgs/games/minecraft-fabric-servers/derivation.nix
+++ b/pkgs/games/minecraft-fabric-servers/derivation.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, nixosTests, jre_headless, version, url, sha256 }:
 stdenv.mkDerivation {
-  pname = "minecraft-server";
+  pname = "minecraft-fabric-server";
   inherit version;
 
   src = fetchurl { inherit url sha256; };
@@ -9,11 +9,11 @@ stdenv.mkDerivation {
 
   installPhase = ''
     mkdir -p $out/bin $out/lib/minecraft
-    cp -v $src $out/lib/minecraft/server.jar
+    cp -v $src $out/lib/minecraft/fabric-server.jar
 
     cat > $out/bin/minecraft-server << EOF
     #!/bin/sh
-    exec ${jre_headless}/bin/java \$@ -jar $out/lib/minecraft/server.jar nogui
+    exec ${jre_headless}/bin/java \$@ -jar $out/lib/minecraft/fabric-server.jar nogui
     EOF
 
     chmod +x $out/bin/minecraft-server
@@ -26,8 +26,8 @@ stdenv.mkDerivation {
   };
 
   meta = with lib; {
-    description = "Minecraft Server";
-    homepage = "https://minecraft.net";
+    description = "Minecraft 1.18.2 server with Fabric modloader";
+    homepage = "https://fabricmc.net";
     license = licenses.unfreeRedistributable;
     platforms = platforms.unix;
     maintainers = with maintainers; [ thoughtpolice tomberek costrouc jyooru ];
