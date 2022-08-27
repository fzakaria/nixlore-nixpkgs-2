From: "kekrby" <kekrby@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/config/gtk/gtk-icon-cache: do not generate icon caches for files in $out/share/icons
Date: Sat, 27 Aug 2022 08:15:45 +0000
Message-ID: <188467.patch.f938099de1be@nixpkgs.nixlore.dev>
In-Reply-To: <188467@nixpkgs.nixlore.dev>
References: <188467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188467/commits/f938099de1beafc96ddb979537d8e1288e12071c
X-GitHub-Login: kekrby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icon caches should be generated for directories under $out/share/icons, as the comments mention, but it is done for files as well which does not make the build fail but results in files under $out/share/icons being turned into empty directories, see /run/current-system/sw/share/icons/gnome-logo-text.svg as an example.
---
 nixos/modules/config/gtk/gtk-icon-cache.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/config/gtk/gtk-icon-cache.nix b/nixos/modules/config/gtk/gtk-icon-cache.nix
index 87d5483e36ab..62f0cc3f090f 100644
--- a/nixos/modules/config/gtk/gtk-icon-cache.nix
+++ b/nixos/modules/config/gtk/gtk-icon-cache.nix
@@ -52,10 +52,8 @@ with lib;
 
     environment.extraSetup = ''
       # For each icon theme directory ...
-
-      find $out/share/icons -mindepth 1 -maxdepth 1 -print0 | while read -d $'\0' themedir
+      find $out/share/icons -exec test -d {} ';' -mindepth 1 -maxdepth 1 -print0 | while read -d $'\0' themedir
       do
-
         # In order to build the cache, the theme dir should be
         # writable. When the theme dir is a symbolic link to somewhere
         # in the nix store it is not writable and it means that only
