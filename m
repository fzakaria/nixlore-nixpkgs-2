From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] runelite: add updateScript
Date: Mon, 11 Sep 2023 22:37:35 +0000
Message-ID: <254634.patch.b4fc3f72d9c2@nixpkgs.nixlore.dev>
In-Reply-To: <254634@nixpkgs.nixlore.dev>
References: <254634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254634/commits/b4fc3f72d9c26cfbe0a381e4de8f6662ae1f5c8a
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/runelite/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
index e5a9b28b8bc1..a4963eb2a9d1 100644
--- a/pkgs/games/runelite/default.nix
+++ b/pkgs/games/runelite/default.nix
@@ -5,6 +5,7 @@
 , maven
 , jre
 , xorg
+, gitUpdater
 }:
 
 maven.buildMavenPackage rec {
@@ -45,6 +46,8 @@ maven.buildMavenPackage rec {
       --add-flags "-jar $out/share/RuneLite.jar"
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Open source Old School RuneScape client";
     homepage = "https://runelite.net/";
