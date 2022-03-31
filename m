From: "Klaymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Better description for different Minecraft versions
Date: Thu, 31 Mar 2022 03:31:17 +0000
Message-ID: <166525.patch.160927e7e34c@nixpkgs.nixlore.dev>
In-Reply-To: <166525@nixpkgs.nixlore.dev>
References: <166525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166525/commits/160927e7e34c5431212ac6865dc04573e2aa1a62
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-fabric-servers/derivation.nix | 3 ++-
 pkgs/top-level/all-packages.nix                    | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/minecraft-fabric-servers/derivation.nix b/pkgs/games/minecraft-fabric-servers/derivation.nix
index fd0e18ea4df9..0a3ffa0686e1 100644
--- a/pkgs/games/minecraft-fabric-servers/derivation.nix
+++ b/pkgs/games/minecraft-fabric-servers/derivation.nix
@@ -26,7 +26,8 @@ stdenv.mkDerivation {
   };
 
   meta = with lib; {
-    description = "Minecraft 1.18.2 server with Fabric modloader";
+    description = "Minecraft server with Fabric modloader. Set
+      services.minecraft-server.package = pkgs.minecraftFabricServers.fabric-1-(14|15|16|17|18);";
     homepage = "https://fabricmc.net";
     license = licenses.unfreeRedistributable;
     platforms = platforms.unix;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30b2d9f1706b..de60a2e15bf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31425,6 +31425,7 @@ with pkgs;
   minecraftServers = import ../games/minecraft-servers { inherit callPackage lib javaPackages; };
   minecraft-server = minecraftServers.vanilla; # backwards compatibility
   minecraftFabricServers = import ../games/minecraft-fabric-servers { inherit callPackage lib javaPackages; };
+  minecraft-fabric-server = minecraftServers.fabric; # default to latest version
 
   moon-buggy = callPackage ../games/moon-buggy { };
 
