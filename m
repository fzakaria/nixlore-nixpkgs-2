From: "cidkid" <67574902+cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnome: make appstream area smaller
Date: Sun, 11 Jul 2021 04:00:33 +0000
Message-ID: <129907.patch.65ec9d1f6931@nixpkgs.nixlore.dev>
In-Reply-To: <129907@nixpkgs.nixlore.dev>
References: <129907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129907/commits/65ec9d1f69316f8c6e76d214080b005b2f7556ba
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 3782d3590684..ef97f5187b5d 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -319,10 +319,7 @@ in
       
       # Appstream refresh so gnome picks up new or changed applications without having to restart gnome
       system.activationScripts = {
-        appstream.text =
-        ''
-          ${pkgs.appstream}/bin/appstreamcli refresh-cache --force
-        '';
+        appstream.text = "${pkgs.appstream}/bin/appstreamcli refresh-cache --force";
       };
     })
 
