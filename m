From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-gtk: remove gnome-settings-daemon
Date: Wed, 03 May 2023 04:55:52 +0000
Message-ID: <229600.patch.70437f966f49@nixpkgs.nixlore.dev>
In-Reply-To: <229600@nixpkgs.nixlore.dev>
References: <229600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229600/commits/70437f966f49b750c9be5ca68189ab8ef469c6a4
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
index 903de4d9a232..030e7119fac3 100644
--- a/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal-gtk/default.nix
@@ -38,7 +38,8 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas # settings exposed by settings portal
     gtk3
     gnome-desktop
-    gnome.gnome-settings-daemon # schemas needed for settings api (mostly useless now that fonts were moved to g-d-s)
+  ] ++ lib.optionals buildPortalsInGnome [
+    gnome.gnome-settings-daemon
   ];
 
   configureFlags = if buildPortalsInGnome then [
