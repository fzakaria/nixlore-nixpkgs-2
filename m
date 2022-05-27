From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix regression in 886d8b7ecfc600fc57047898ed3b1fceef39b613
Date: Fri, 27 May 2022 08:38:51 +0000
Message-ID: <174886.patch.4ac729d48fa8@nixpkgs.nixlore.dev>
In-Reply-To: <174886@nixpkgs.nixlore.dev>
References: <174886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174886/commits/4ac729d48fa89ba4cb7433027b51f4dce97ec39f
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still inherit dconf and vte for xfce.
Fixes #174880

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/desktops/xfce/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 8ab14656690e..4b6a0a8dfe48 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -207,10 +207,11 @@ lib.makeScope pkgs.newScope (self: with self; {
   xfce4_power_manager_gtk3 = throw "xfce.xfce4_power_manager_gtk3 has been removed, use xfce.xfce4-power-manager instead"; # added 2022-05-24
   gtk = throw "xfce.gtk has been removed, use gtk2 instead"; # added 2022-05-24
   gtksourceview = throw "xfce.gtksourceview has been removed, use gtksourceview instead"; # added 2022-05-24
-  dconf = throw "xfce.dconf has been removed, use dconf instead"; # added 2022-05-24
-  vte = throw "xfce.vte has been removed, use vte instead"; # added 2022-05-24
 
   xinitrc = xfce4-session.xinitrc; # added 2019-11-04
 
   thunar-bare = thunar.override { thunarPlugins = []; };  # added 2019-11-04
+
+  # added 2019-11-30
+  inherit (pkgs) dconf vte;
 })
