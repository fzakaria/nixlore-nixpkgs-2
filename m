From: "K1aymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Only Vanilla and Fabric (Forge broken), fabric package
Date: Sun, 06 Nov 2022 19:59:24 +0000
Message-ID: <199893.patch.fe066b869410@nixpkgs.nixlore.dev>
In-Reply-To: <199893@nixpkgs.nixlore.dev>
References: <199893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199893/commits/fe066b8694100201d4d9cda278d35f8fe446349c
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/default.nix    |  5 ++++-
 pkgs/games/minecraft-servers/derivation.nix | 18 +++++++++---------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/minecraft-servers/default.nix b/pkgs/games/minecraft-servers/default.nix
index 393f594f25dd..12949c36e88b 100644
--- a/pkgs/games/minecraft-servers/default.nix
+++ b/pkgs/games/minecraft-servers/default.nix
@@ -2,8 +2,10 @@
 let
   servers = lib.importJSON ./servers.json;
   vanillaServers = lib.filterAttrs (n: v: lib.hasPrefix "vanilla-" n) servers;
+  fabricServers = lib.filterAttrs (n: v: lib.hasPrefix "fabric-" n) servers;
 
   latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.catAttrs "version" (lib.collect (x: x ? version) vanillaServers)));
+  latestFabric = lib.last (builtins.sort lib.versionOlder (builtins.catAttrs "version" (lib.collect (x: x ? version) fabricServers)));
   escapeVersion = builtins.replaceStrings [ "." ] [ "-" ];
 
   getJavaVersion = v: (builtins.getAttr "openjdk${toString v}" javaPackages.compiler).headless;
@@ -16,10 +18,11 @@ let
         jre_headless = getJavaVersion (if value.javaVersion == null then 8 else value.javaVersion); # versions <= 1.6 will default to 8
       };
     })
-    servers;
+    (lib.mergeAttrs vanillaServers fabricServers); # Forge servers broken
 in
 lib.recurseIntoAttrs (
   packages // {
     vanilla = builtins.getAttr "vanilla-${lib.concatStringsSep "-" (lib.take 2 (lib.splitString "." latestVersion))}" packages;
+    fabric = builtins.getAttr "fabric-${lib.concatStringsSep "-" (lib.take 2 (lib.splitString "." latestFabric))}" packages;
   }
 )
diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
index 5e153d439bbf..4a5466f2ba52 100644
--- a/pkgs/games/minecraft-servers/derivation.nix
+++ b/pkgs/games/minecraft-servers/derivation.nix
@@ -7,17 +7,17 @@ stdenv.mkDerivation {
 
   preferLocalBuild = true;
 
-  installPhase = ''
-    mkdir -p $out/bin $out/lib/minecraft
-    cp -v $src $out/lib/minecraft/server.jar
+  installPhase =''
+      mkdir -p $out/bin $out/lib/minecraft
+      cp -v $src $out/lib/minecraft/server.jar
 
-    cat > $out/bin/minecraft-server << EOF
-    #!/bin/sh
-    exec ${jre_headless}/bin/java \$@ -jar $out/lib/minecraft/server.jar nogui
-    EOF
+      cat > $out/bin/minecraft-server << EOF
+      #!/bin/sh
+      exec ${jre_headless}/bin/java \$@ -jar $out/lib/minecraft/server.jar nogui
+      EOF
 
-    chmod +x $out/bin/minecraft-server
-  '';
+      chmod +x $out/bin/minecraft-server
+    '';
 
   dontUnpack = true;
 
