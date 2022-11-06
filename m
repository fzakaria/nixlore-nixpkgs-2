From: "K1aymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] use version attribute instead of server name
Date: Sun, 06 Nov 2022 19:59:22 +0000
Message-ID: <199893.patch.00e0eeccb5c1@nixpkgs.nixlore.dev>
In-Reply-To: <199893@nixpkgs.nixlore.dev>
References: <199893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199893/commits/00e0eeccb5c1dc04307d6546428f678a427ff08e
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/default.nix   |  13 ++-
 pkgs/games/minecraft-servers/servers.json  | 128 +++++++++++++++++++++
 pkgs/games/minecraft-servers/versions.json | 110 ------------------
 3 files changed, 135 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/games/minecraft-servers/servers.json
 delete mode 100644 pkgs/games/minecraft-servers/versions.json

diff --git a/pkgs/games/minecraft-servers/default.nix b/pkgs/games/minecraft-servers/default.nix
index f3d4aad16698..e853b0d504eb 100644
--- a/pkgs/games/minecraft-servers/default.nix
+++ b/pkgs/games/minecraft-servers/default.nix
@@ -1,24 +1,25 @@
 { callPackage, lib, javaPackages }:
 let
-  versions = lib.importJSON ./versions.json;
+  servers = lib.importJSON ./servers.json;
+  vanillaServers = lib.filterAttrs (n: v: lib.hasPrefix "vanilla-" n) servers;
 
-  latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.attrNames versions));
+  latestVersion = lib.last (builtins.sort lib.versionOlder (builtins.catAttrs "version" (lib.collect (x: x ? version) vanillaServers)));
   escapeVersion = builtins.replaceStrings [ "." ] [ "-" ];
 
   getJavaVersion = v: (builtins.getAttr "openjdk${toString v}" javaPackages.compiler).headless;
 
   packages = lib.mapAttrs'
-    (version: value: {
-      name = "vanilla-${escapeVersion version}";
+    (server: value: {
+      name = "${escapeVersion server}";
       value = callPackage ./derivation.nix {
         inherit (value) version url sha1;
         jre_headless = getJavaVersion (if value.javaVersion == null then 8 else value.javaVersion); # versions <= 1.6 will default to 8
       };
     })
-    versions;
+    servers;
 in
 lib.recurseIntoAttrs (
   packages // {
-    vanilla = builtins.getAttr "vanilla-${escapeVersion latestVersion}" packages;
+    vanilla = builtins.getAttr "vanilla-${lib.concatStringsSep "-" (lib.take 2 (lib.splitString "." latestVersion))}" packages;
   }
 )
diff --git a/pkgs/games/minecraft-servers/servers.json b/pkgs/games/minecraft-servers/servers.json
new file mode 100644
index 000000000000..e49b98099a57
--- /dev/null
+++ b/pkgs/games/minecraft-servers/servers.json
@@ -0,0 +1,128 @@
+{
+  "vanilla-1.19": {
+    "url": "https://piston-data.mojang.com/v1/objects/f69c284232d7c7580bd89a5a4931c3581eae1378/server.jar",
+    "sha1": "f69c284232d7c7580bd89a5a4931c3581eae1378",
+    "version": "1.19.2",
+    "javaVersion": 17,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.18": {
+    "url": "https://launcher.mojang.com/v1/objects/c8f83c5655308435b3dcf03c06d9fe8740a77469/server.jar",
+    "sha1": "c8f83c5655308435b3dcf03c06d9fe8740a77469",
+    "version": "1.18.2",
+    "javaVersion": 17,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.17": {
+    "url": "https://launcher.mojang.com/v1/objects/a16d67e5807f57fc4e550299cf20226194497dc2/server.jar",
+    "sha1": "a16d67e5807f57fc4e550299cf20226194497dc2",
+    "version": "1.17.1",
+    "javaVersion": 16,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.16": {
+    "url": "https://launcher.mojang.com/v1/objects/1b557e7b033b583cd9f66746b7a9ab1ec1673ced/server.jar",
+    "sha1": "1b557e7b033b583cd9f66746b7a9ab1ec1673ced",
+    "version": "1.16.5",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.15": {
+    "url": "https://launcher.mojang.com/v1/objects/bb2b6b1aefcd70dfd1892149ac3a215f6c636b07/server.jar",
+    "sha1": "bb2b6b1aefcd70dfd1892149ac3a215f6c636b07",
+    "version": "1.15.2",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.14": {
+    "url": "https://launcher.mojang.com/v1/objects/3dc3d84a581f14691199cf6831b71ed1296a9fdf/server.jar",
+    "sha1": "3dc3d84a581f14691199cf6831b71ed1296a9fdf",
+    "version": "1.14.4",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.13": {
+    "url": "https://launcher.mojang.com/v1/objects/3737db93722a9e39eeada7c27e7aca28b144ffa7/server.jar",
+    "sha1": "3737db93722a9e39eeada7c27e7aca28b144ffa7",
+    "version": "1.13.2",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.12": {
+    "url": "https://launcher.mojang.com/v1/objects/886945bfb2b978778c3a0288fd7fab09d315b25f/server.jar",
+    "sha1": "886945bfb2b978778c3a0288fd7fab09d315b25f",
+    "version": "1.12.2",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.11": {
+    "url": "https://launcher.mojang.com/v1/objects/f00c294a1576e03fddcac777c3cf4c7d404c4ba4/server.jar",
+    "sha1": "f00c294a1576e03fddcac777c3cf4c7d404c4ba4",
+    "version": "1.11.2",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.10": {
+    "url": "https://launcher.mojang.com/v1/objects/3d501b23df53c548254f5e3f66492d178a48db63/server.jar",
+    "sha1": "3d501b23df53c548254f5e3f66492d178a48db63",
+    "version": "1.10.2",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.9": {
+    "url": "https://launcher.mojang.com/v1/objects/edbb7b1758af33d365bf835eb9d13de005b1e274/server.jar",
+    "sha1": "edbb7b1758af33d365bf835eb9d13de005b1e274",
+    "version": "1.9.4",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.8": {
+    "url": "https://launcher.mojang.com/v1/objects/b58b2ceb36e01bcd8dbf49c8fb66c55a9f0676cd/server.jar",
+    "sha1": "b58b2ceb36e01bcd8dbf49c8fb66c55a9f0676cd",
+    "version": "1.8.9",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.7": {
+    "url": "https://launcher.mojang.com/v1/objects/4cec86a928ec171fdc0c6b40de2de102f21601b5/server.jar",
+    "sha1": "4cec86a928ec171fdc0c6b40de2de102f21601b5",
+    "version": "1.7.9",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.6": {
+    "url": "https://launcher.mojang.com/v1/objects/050f93c1f3fe9e2052398f7bd6aca10c63d64a87/server.jar",
+    "sha1": "050f93c1f3fe9e2052398f7bd6aca10c63d64a87",
+    "version": "1.6.4",
+    "javaVersion": null,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.5": {
+    "url": "https://launcher.mojang.com/v1/objects/f9ae3f651319151ce99a0bfad6b34fa16eb6775f/server.jar",
+    "sha1": "f9ae3f651319151ce99a0bfad6b34fa16eb6775f",
+    "version": "1.5.2",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.4": {
+    "url": "https://launcher.mojang.com/v1/objects/2f0ec8efddd2f2c674c77be9ddb370b727dec676/server.jar",
+    "sha1": "2f0ec8efddd2f2c674c77be9ddb370b727dec676",
+    "version": "1.4.7",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.3": {
+    "url": "https://launcher.mojang.com/v1/objects/3de2ae6c488135596e073a9589842800c9f53bfe/server.jar",
+    "sha1": "3de2ae6c488135596e073a9589842800c9f53bfe",
+    "version": "1.3.2",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  },
+  "vanilla-1.2": {
+    "url": "https://launcher.mojang.com/v1/objects/d8321edc9470e56b8ad5c67bbd16beba25843336/server.jar",
+    "sha1": "d8321edc9470e56b8ad5c67bbd16beba25843336",
+    "version": "1.2.5",
+    "javaVersion": 8,
+    "modloader": "vanilla"
+  }
+}
diff --git a/pkgs/games/minecraft-servers/versions.json b/pkgs/games/minecraft-servers/versions.json
deleted file mode 100644
index 8dce87bb301d..000000000000
--- a/pkgs/games/minecraft-servers/versions.json
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  "1.19": {
-    "url": "https://piston-data.mojang.com/v1/objects/f69c284232d7c7580bd89a5a4931c3581eae1378/server.jar",
-    "sha1": "f69c284232d7c7580bd89a5a4931c3581eae1378",
-    "version": "1.19.2",
-    "javaVersion": 17
-  },
-  "1.18": {
-    "url": "https://launcher.mojang.com/v1/objects/c8f83c5655308435b3dcf03c06d9fe8740a77469/server.jar",
-    "sha1": "c8f83c5655308435b3dcf03c06d9fe8740a77469",
-    "version": "1.18.2",
-    "javaVersion": 17
-  },
-  "1.17": {
-    "url": "https://launcher.mojang.com/v1/objects/a16d67e5807f57fc4e550299cf20226194497dc2/server.jar",
-    "sha1": "a16d67e5807f57fc4e550299cf20226194497dc2",
-    "version": "1.17.1",
-    "javaVersion": 16
-  },
-  "1.16": {
-    "url": "https://launcher.mojang.com/v1/objects/1b557e7b033b583cd9f66746b7a9ab1ec1673ced/server.jar",
-    "sha1": "1b557e7b033b583cd9f66746b7a9ab1ec1673ced",
-    "version": "1.16.5",
-    "javaVersion": 8
-  },
-  "1.15": {
-    "url": "https://launcher.mojang.com/v1/objects/bb2b6b1aefcd70dfd1892149ac3a215f6c636b07/server.jar",
-    "sha1": "bb2b6b1aefcd70dfd1892149ac3a215f6c636b07",
-    "version": "1.15.2",
-    "javaVersion": 8
-  },
-  "1.14": {
-    "url": "https://launcher.mojang.com/v1/objects/3dc3d84a581f14691199cf6831b71ed1296a9fdf/server.jar",
-    "sha1": "3dc3d84a581f14691199cf6831b71ed1296a9fdf",
-    "version": "1.14.4",
-    "javaVersion": 8
-  },
-  "1.13": {
-    "url": "https://launcher.mojang.com/v1/objects/3737db93722a9e39eeada7c27e7aca28b144ffa7/server.jar",
-    "sha1": "3737db93722a9e39eeada7c27e7aca28b144ffa7",
-    "version": "1.13.2",
-    "javaVersion": 8
-  },
-  "1.12": {
-    "url": "https://launcher.mojang.com/v1/objects/886945bfb2b978778c3a0288fd7fab09d315b25f/server.jar",
-    "sha1": "886945bfb2b978778c3a0288fd7fab09d315b25f",
-    "version": "1.12.2",
-    "javaVersion": 8
-  },
-  "1.11": {
-    "url": "https://launcher.mojang.com/v1/objects/f00c294a1576e03fddcac777c3cf4c7d404c4ba4/server.jar",
-    "sha1": "f00c294a1576e03fddcac777c3cf4c7d404c4ba4",
-    "version": "1.11.2",
-    "javaVersion": 8
-  },
-  "1.10": {
-    "url": "https://launcher.mojang.com/v1/objects/3d501b23df53c548254f5e3f66492d178a48db63/server.jar",
-    "sha1": "3d501b23df53c548254f5e3f66492d178a48db63",
-    "version": "1.10.2",
-    "javaVersion": 8
-  },
-  "1.9": {
-    "url": "https://launcher.mojang.com/v1/objects/edbb7b1758af33d365bf835eb9d13de005b1e274/server.jar",
-    "sha1": "edbb7b1758af33d365bf835eb9d13de005b1e274",
-    "version": "1.9.4",
-    "javaVersion": 8
-  },
-  "1.8": {
-    "url": "https://launcher.mojang.com/v1/objects/b58b2ceb36e01bcd8dbf49c8fb66c55a9f0676cd/server.jar",
-    "sha1": "b58b2ceb36e01bcd8dbf49c8fb66c55a9f0676cd",
-    "version": "1.8.9",
-    "javaVersion": 8
-  },
-  "1.7": {
-    "url": "https://launcher.mojang.com/v1/objects/4cec86a928ec171fdc0c6b40de2de102f21601b5/server.jar",
-    "sha1": "4cec86a928ec171fdc0c6b40de2de102f21601b5",
-    "version": "1.7.9",
-    "javaVersion": 8
-  },
-  "1.6": {
-    "url": "https://launcher.mojang.com/v1/objects/050f93c1f3fe9e2052398f7bd6aca10c63d64a87/server.jar",
-    "sha1": "050f93c1f3fe9e2052398f7bd6aca10c63d64a87",
-    "version": "1.6.4",
-    "javaVersion": null
-  },
-  "1.5": {
-    "url": "https://launcher.mojang.com/v1/objects/f9ae3f651319151ce99a0bfad6b34fa16eb6775f/server.jar",
-    "sha1": "f9ae3f651319151ce99a0bfad6b34fa16eb6775f",
-    "version": "1.5.2",
-    "javaVersion": 8
-  },
-  "1.4": {
-    "url": "https://launcher.mojang.com/v1/objects/2f0ec8efddd2f2c674c77be9ddb370b727dec676/server.jar",
-    "sha1": "2f0ec8efddd2f2c674c77be9ddb370b727dec676",
-    "version": "1.4.7",
-    "javaVersion": 8
-  },
-  "1.3": {
-    "url": "https://launcher.mojang.com/v1/objects/3de2ae6c488135596e073a9589842800c9f53bfe/server.jar",
-    "sha1": "3de2ae6c488135596e073a9589842800c9f53bfe",
-    "version": "1.3.2",
-    "javaVersion": 8
-  },
-  "1.2": {
-    "url": "https://launcher.mojang.com/v1/objects/d8321edc9470e56b8ad5c67bbd16beba25843336/server.jar",
-    "sha1": "d8321edc9470e56b8ad5c67bbd16beba25843336",
-    "version": "1.2.5",
-    "javaVersion": 8
-  }
-}
