From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] discord-development: init at {0.0.216,0.0.8778}
Date: Fri, 05 May 2023 18:22:16 +0000
Message-ID: <230163.patch.fd5e71c41cf3@nixpkgs.nixlore.dev>
In-Reply-To: <230163@nixpkgs.nixlore.dev>
References: <230163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230163/commits/fd5e71c41cf3ba6a77617b3250d4aaf214737f31
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5333d97bdc62f120dc259bd6bca605af41ee5ff5)
---
 .../instant-messengers/discord/default.nix        | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix                   |  8 +++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 441b15e519f7..8790441b8bf0 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -4,10 +4,12 @@ let
     stable = "0.0.26";
     ptb = "0.0.42";
     canary = "0.0.151";
+    development = "0.0.216";
   } else {
     stable = "0.0.273";
     ptb = "0.0.59";
     canary = "0.0.283";
+    development = "0.0.8778";
   };
   version = versions.${branch};
   srcs = rec {
@@ -24,6 +26,10 @@ let
         url = "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
         sha256 = "sha256-ZN+lEGtSajgYsyMoGRmyTZCpUGVmb9LKgVv89NA4m7U=";
       };
+      development = fetchurl {
+        url = "https://dl-development.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
+        sha256 = "sha256-lQnIQC7Wek7OYDzZvLIJfb8I4oATD8pSB+mjQMPyqYQ=";
+      };
     };
     x86_64-darwin = {
       stable = fetchurl {
@@ -38,6 +44,10 @@ let
         url = "https://dl-canary.discordapp.net/apps/osx/${version}/DiscordCanary.dmg";
         sha256 = "0mqpk1szp46mih95x42ld32rrspc6jx1j7qdaxf01whzb3d4pi9l";
       };
+      development = fetchurl {
+        url = "https://dl-development.discordapp.net/apps/osx/${version}/DiscordDevelopment.dmg";
+        sha256 = "sha256-K4rlShYhmsjT2QHjb6+IbCXJFK+9REIx/gW68bcVSVc=";
+      };
     };
     aarch64-darwin = x86_64-darwin;
   };
@@ -83,6 +93,11 @@ let
           binaryName = if stdenv.isLinux then "DiscordCanary" else desktopName;
           desktopName = "Discord Canary";
         };
+        development = rec {
+          pname = "discord-development";
+          binaryName = if stdenv.isLinux then "DiscordDevelopment" else desktopName;
+          desktopName = "Discord Development";
+        };
       }
   );
 in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce162afe707f..d26c82d443c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37813,7 +37813,13 @@ with pkgs;
     branch = "canary";
   };
 
-  golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah {};
+  discord-development = import ../applications/networking/instant-messengers/discord {
+    inherit lib stdenv;
+    inherit (pkgs) callPackage fetchurl;
+    branch = "development";
+  };
+
+  golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah { };
 
   linkchecker = callPackage ../tools/networking/linkchecker { };
 
