From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tt-rss: remove old files on update
Date: Fri, 07 May 2021 19:41:39 +0000
Message-ID: <122095.patch.aade59bf3c7e@nixpkgs.nixlore.dev>
In-Reply-To: <122095@nixpkgs.nixlore.dev>
References: <122095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122095/commits/aade59bf3c7ed6f56792d1792f10fc82e061531f
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current code would only remove one file called "*" in /var/lib/tt-rss
instead of cleaning the directory.

En passant, only make directories writable (to allow new file creation)
instead of all files. tt-rss works fine without self-modifying php
code;)
---
 nixos/modules/services/web-apps/tt-rss.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index 6a29f10d1195..e1baed9563d6 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -590,8 +590,16 @@ let
               else "";
 
         in ''
-          rm -rf "${cfg.root}/*"
+          # writing permission to wipe the folder
+          chmod -R u+w "${cfg.root}"
+          # so that the glob just after does not fail
+          touch "${cfg.root}/some_file"
+          # wipe the folder
+          rm -r "${cfg.root}"/*
+          # repopulate it, copy is read only
           cp -r "${pkgs.tt-rss}/"* "${cfg.root}"
+          # make directories writable because tt-rss needs it
+          find "${cfg.root}" -type d -execdir chmod ug+w '{}' ';'
           ${optionalString (cfg.pluginPackages != []) ''
             for plugin in ${concatStringsSep " " cfg.pluginPackages}; do
               cp -r "$plugin"/* "${cfg.root}/plugins.local/"
@@ -603,7 +611,6 @@ let
             done
           ''}
           ln -sf "${tt-rss-config}" "${cfg.root}/config.php"
-          chmod -R 755 "${cfg.root}"
         ''
 
         + (optionalString (cfg.database.type == "pgsql") ''
