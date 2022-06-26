From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-development: init at {0.0.202,0.0.8759}
Date: Sun, 26 Jun 2022 17:00:32 +0000
Message-ID: <179212.patch.204ab891a534@nixpkgs.nixlore.dev>
In-Reply-To: <179212@nixpkgs.nixlore.dev>
References: <179212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179212/commits/204ab891a5346b7a759415280fb5a42ced6e3eb3
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also enables aarch64-darwin support for both Canary and the new
Development branch, based on #179379. Thanks :)
---
 .../instant-messengers/discord/default.nix    | 59 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  6 ++
 2 files changed, 47 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 87fad54f7bc6..1c1cf9df604c 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -4,18 +4,15 @@ let
     stable = "0.0.18";
     ptb = "0.0.29";
     canary = "0.0.135";
+    development = "0.0.202";
   } else {
     stable = "0.0.264";
     ptb = "0.0.59";
     canary = "0.0.283";
+    development = "0.0.8759";
   };
   version = versions.${branch};
-  srcs = let
-    darwin-ptb = fetchurl {
-      url = "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
-      sha256 = "sha256-LS7KExVXkOv8O/GrisPMbBxg/pwoDXIOo1dK9wk1yB8=";
-    };
-  in {
+  srcs = rec {
     x86_64-linux = {
       stable = fetchurl {
         url =
@@ -32,22 +29,42 @@ let
           "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
         sha256 = "sha256-dmG+3BWS1BMHHQAv4fsXuObVeAJBeD+TqnyQz69AMac=";
       };
+      development = fetchurl {
+        url =
+          "https://dl-development.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
+        sha256 = "sha256-+OqIhjGr6y5xtFE5MpVlPM/Y7KCU66HH93/OIxgdq3k=";
+      };
     };
-    x86_64-darwin = {
-      stable = fetchurl {
-        url = "https://dl.discordapp.net/apps/osx/${version}/Discord.dmg";
-        sha256 = "1jvlxmbfqhslsr16prsgbki77kq7i3ipbkbn67pnwlnis40y9s7p";
+
+    aarch64-darwin = {
+      ptb = fetchurl {
+        url =
+          "https://dl-ptb.discordapp.net/apps/osx/${version}/DiscordPTB.dmg";
+        sha256 = "sha256-LS7KExVXkOv8O/GrisPMbBxg/pwoDXIOo1dK9wk1yB8=";
       };
-      ptb = darwin-ptb;
       canary = fetchurl {
         url =
           "https://dl-canary.discordapp.net/apps/osx/${version}/DiscordCanary.dmg";
         sha256 = "0mqpk1szp46mih95x42ld32rrspc6jx1j7qdaxf01whzb3d4pi9l";
       };
+      development = fetchurl {
+        url =
+          "https://dl-development.discordapp.net/apps/osx/${version}/DiscordDevelopment.dmg";
+        sha256 = "sha256-F/OR0l1Rh/YQaR5V/kmSLNQPwvFeWj/NfgY8fUYg9fA=";
+      };
     };
-    # Only PTB bundles a MachO Universal binary with ARM support.
-    aarch64-darwin = { ptb = darwin-ptb; };
+
+    # Stable does not (yet) provide aarch64-darwin support. PTB, Canary, and Development do.
+    x86_64-darwin = aarch64-darwin
+      // {
+        stable = fetchurl {
+          url =
+            "https://dl.discordapp.net/apps/osx/${version}/Discord.dmg";
+          sha256 = "1jvlxmbfqhslsr16prsgbki77kq7i3ipbkbn67pnwlnis40y9s7p";
+        };
+      };
   };
+
   src = srcs.${stdenv.hostPlatform.system}.${branch};
 
   meta = with lib; {
@@ -56,10 +73,11 @@ let
     downloadPage = "https://discordapp.com/download";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ ldesgoui MP2E devins2518 ];
+    maintainers = with maintainers; [ ldesgoui MP2E devins2518 ivar ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ]
-      ++ lib.optionals (branch == "ptb") [ "aarch64-darwin" ];
+      ++ lib.optionals (branch != "stable") [ "aarch64-darwin" ];
   };
+
   package = if stdenv.isLinux then ./linux.nix else ./darwin.nix;
 
   openasar = callPackage ./openasar.nix { };
@@ -72,21 +90,26 @@ let
       })
     )
     {
-      stable = rec {
+      stable = {
         pname = "discord";
         binaryName = "Discord";
         desktopName = "Discord";
       };
-      ptb = rec {
+      ptb = {
         pname = "discord-ptb";
         binaryName = "DiscordPTB";
         desktopName = "Discord PTB";
       };
-      canary = rec {
+      canary = {
         pname = "discord-canary";
         binaryName = "DiscordCanary";
         desktopName = "Discord Canary";
       };
+      development = {
+        pname = "discord-development";
+        binaryName = "DiscordDevelopment";
+        desktopName = "Discord Development";
+      };
     }
   );
 in packages.${branch}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 802cb1ccf30b..47ee956f023a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35619,6 +35619,12 @@ with pkgs;
     branch = "canary";
   };
 
+  discord-development = import ../applications/networking/instant-messengers/discord {
+    inherit lib stdenv;
+    inherit (pkgs) callPackage fetchurl;
+    branch = "development";
+  };
+
   golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah {};
 
   linkchecker = callPackage ../tools/networking/linkchecker { };
