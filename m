From: "K1aymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Fix error
Date: Sun, 06 Nov 2022 19:59:29 +0000
Message-ID: <199893.patch.a3288a361e85@nixpkgs.nixlore.dev>
In-Reply-To: <199893@nixpkgs.nixlore.dev>
References: <199893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199893/commits/a3288a361e85d5a0f07fee131248715f2883f6a9
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minecraft-servers/default.nix b/pkgs/games/minecraft-servers/default.nix
index 118d76158301..eb8e502e9eed 100644
--- a/pkgs/games/minecraft-servers/default.nix
+++ b/pkgs/games/minecraft-servers/default.nix
@@ -2,7 +2,7 @@
 let
   servers = lib.importJSON ./servers.json;
   vanillaServers = lib.filterAttrs (n: v: lib.hasPrefix "vanilla-" n) servers;
-  vanillaServers = lib.filterAttrs (n: v: lib.hasPrefix "fabric-" n) servers;
+  fabricServers = lib.filterAttrs (n: v: lib.hasPrefix "fabric-" n) servers;
 
   latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.catAttrs "version" (lib.collect (x: x ? version) vanillaServers)));
   latestFabric = lib.last (builtins.sort lib.versionOlder (builtins.catAttrs "version" (lib.collect (x: x ? version) fabricServers)));
