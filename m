From: "Jade" <jade@witchof.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xivlauncher: added optional gamemode support
Date: Tue, 08 Aug 2023 18:36:04 +0000
Message-ID: <247984.patch.00f250f6915b@nixpkgs.nixlore.dev>
In-Reply-To: <247984@nixpkgs.nixlore.dev>
References: <247984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247984/commits/00f250f6915b245391dfad6ccb101f750fe63486
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xivlauncher/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
index f98771ec0fbf..b8a82a59faed 100644
--- a/pkgs/games/xivlauncher/default.nix
+++ b/pkgs/games/xivlauncher/default.nix
@@ -1,6 +1,8 @@
-{ lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, SDL2, libsecret, glib, gnutls, aria2, steam, gst_all_1
+{ lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, SDL2, libsecret, gamemode, glib, gnutls, aria2, steam, gst_all_1
 , copyDesktopItems, makeDesktopItem, makeWrapper
-, useSteamRun ? true }:
+, useSteamRun ? true
+, withGameMode ? false
+}:
 
 let
   rev = "1.0.4";
@@ -42,6 +44,7 @@ in
     postFixup = lib.optionalString useSteamRun (let
       steam-run = (steam.override {
         extraPkgs = pkgs: [ pkgs.libunwind ];
+        extraLibraries = pkgs: (lib.optionals withGameMode [ gamemode ]);
       }).run;
     in ''
       substituteInPlace $out/bin/XIVLauncher.Core \
