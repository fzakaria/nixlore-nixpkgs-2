From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steam: add udev to non-game-sepcific deps for SteamVR
Date: Sun, 16 Apr 2023 11:26:36 +0000
Message-ID: <226451.patch.e2700c1bce73@nixpkgs.nixlore.dev>
In-Reply-To: <226451@nixpkgs.nixlore.dev>
References: <226451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226451/commits/e2700c1bce733351feecf677216579bae48b84a4
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SteamVR is arguably part of Steam and udev should already exist on every system
anyways, so closure size increase is minimal.
---
 pkgs/games/steam/fhsenv.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 8d461104eaac..5bf7972a6d90 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -131,6 +131,9 @@ in buildFHSUserEnv rec {
     tbb
     zlib
 
+    # SteamVR
+    udev
+
     # Other things from runtime
     glib
     gtk2
@@ -177,7 +180,6 @@ in buildFHSUserEnv rec {
     xorg.xkeyboardconfig
     xorg.libpciaccess
     xorg.libXScrnSaver # Dead Cells
-    udev # Shadow of the Tomb Raider
     icu # dotnet runtime, e.g. Stardew Valley
 
     # screeps dependencies
