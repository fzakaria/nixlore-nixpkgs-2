From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-appservice-discord: patch to use new API endpoint
Date: Thu, 01 Oct 2020 16:17:01 +0000
Message-ID: <99299.patch.b827a3ceaef1@nixpkgs.nixlore.dev>
In-Reply-To: <99299@nixpkgs.nixlore.dev>
References: <99299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99299/commits/b827a3ceaef18c5e734ddc07a81253ffe7db2a52
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discord's API is migrating from discordapp.com to discord.com
and will only be accessible through the latter domain after 2020-11-07.

This patch allows the current stable release of the bridge program to
continue working beyond that date.

See https://github.com/Half-Shot/matrix-appservice-discord/issues/611

(cherry picked from commit afc0337c22afc726452f01b7ac86d140006c652e)
---
 pkgs/servers/matrix-appservice-discord/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
index beb3ad70c791..22182bf43f44 100644
--- a/pkgs/servers/matrix-appservice-discord/default.nix
+++ b/pkgs/servers/matrix-appservice-discord/default.nix
@@ -9,6 +9,17 @@ let
 in nodePackages."matrix-appservice-discord-git+https://github.com/Half-Shot/matrix-appservice-discord.git#v0.5.2".override {
   nativeBuildInputs = [ pkgs.makeWrapper ];
 
+  # Discord's API is migrating from discordapp.com to discord.com
+  # and will only be accessible through the latter domain after 2020-11-07.
+  # The CDN domain (cdn.discordapp.com) remains unchanged.
+  # https://github.com/Half-Shot/matrix-appservice-discord/issues/611
+  preRebuild = ''
+    shopt -s globstar
+    sed -i 's|https://discordapp.com|https://discord.com|g' \
+      ./node_modules/discord.js/src/**/*.js \
+      ./src/**/*.ts
+  '';
+
   postInstall = ''
     # compile Typescript sources
     npm run build
