From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: add gsettings-desktop-schemas to FHS env
Date: Fri, 20 May 2022 22:12:10 +0000
Message-ID: <173811.patch.5d89f3c0fa15@nixpkgs.nixlore.dev>
In-Reply-To: <173811@nixpkgs.nixlore.dev>
References: <173811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173811/commits/5d89f3c0fa15b9e5254d66accf54c14946d6fc9b
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed by Hadean Lands, which uses Lectrote, a GTK application. Without
schemas saving and loading crashes the game.
---
 pkgs/games/steam/fhsenv.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index d18accd0d546..b12d49e0a16f 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -37,6 +37,10 @@ let
       # electron based launchers need newer versions of these libraries than what runtime provides
       mesa
       sqlite
+
+      # Hadean Lands
+      gtk3
+      gsettings-desktop-schemas
     ] ++ lib.optional withJava jdk8 # TODO: upgrade https://github.com/NixOS/nixpkgs/pull/89731
       ++ lib.optional withPrimus primus
       ++ extraPkgs pkgs;
