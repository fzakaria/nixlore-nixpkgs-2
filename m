From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam.fhsenv: move gtk3 to targetPkgs
Date: Thu, 08 Apr 2021 17:57:55 +0000
Message-ID: <118836.patch.d75f53b89809@nixpkgs.nixlore.dev>
In-Reply-To: <118836@nixpkgs.nixlore.dev>
References: <118836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118836/commits/d75f53b8980963b10fb9a318df96c1a86e5351fb
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tracker` packages does not build consistently, and
hydra only has the 64bit version in cache.

Moving it to targetPkgs allows for 64bit machines to
only include the 64 bit version of the package
---
 pkgs/games/steam/fhsenv.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 1a2ca5161eb7..967c27788b3c 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -86,6 +86,8 @@ in buildFHSUserEnv rec {
     steamPackages.steam
     # License agreement
     gnome3.zenity
+
+    gtk3 # 32 bit version of tracker does not like to build, see https://github.com/NixOS/nixpkgs/issues/118155
   ] ++ commonTargetPkgs pkgs;
 
   multiPkgs = pkgs: with pkgs; [
@@ -113,7 +115,6 @@ in buildFHSUserEnv rec {
     udev # shadow of the tomb raider
 
     ## screeps dependencies
-    gtk3
     dbus
     zlib
     glib
