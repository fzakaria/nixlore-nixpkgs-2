From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome-keyring: also enable dconf if active
Date: Fri, 27 May 2022 12:07:31 +0000
Message-ID: <174918.patch.44d94ae84779@nixpkgs.nixlore.dev>
In-Reply-To: <174918@nixpkgs.nixlore.dev>
References: <174918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174918/commits/44d94ae84779dd70845a04497b069a1c9a7bd619
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome-keyring needs dconf at runtime and exits with relatively cryptic
error messages if it's not available. Even worse, this adds a one minute
timeout for gnome-keyring to every pam authentication due to the gnome
keyring unlocking module we enable by default.
---
 nixos/modules/services/desktops/gnome/gnome-keyring.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/gnome/gnome-keyring.nix b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
index d821da164beb..eb5cd27069da 100644
--- a/nixos/modules/services/desktops/gnome/gnome-keyring.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-keyring.nix
@@ -43,6 +43,8 @@ with lib;
 
   config = mkIf config.services.gnome.gnome-keyring.enable {
 
+    programs.dconf.enable = true; # crashes without it
+
     environment.systemPackages = [ pkgs.gnome.gnome-keyring ];
 
     services.dbus.packages = [ pkgs.gnome.gnome-keyring pkgs.gcr ];
