From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geoclue2: allow Phosh to use geoclue
Date: Thu, 08 Jul 2021 09:50:16 +0000
Message-ID: <129630.patch.451f868dcbac@nixpkgs.nixlore.dev>
In-Reply-To: <129630@nixpkgs.nixlore.dev>
References: <129630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129630/commits/451f868dcbac11ad04445704d980de3c05a30f49
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/phosh.nix             | 5 +++++
 nixos/modules/services/desktops/geoclue2.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/phosh.nix b/nixos/modules/programs/phosh.nix
index cba3f73768ec..1495c6158760 100644
--- a/nixos/modules/programs/phosh.nix
+++ b/nixos/modules/programs/phosh.nix
@@ -159,5 +159,10 @@ in {
       if builtins.isPath cfg.phocConfig then cfg.phocConfig
       else if builtins.isString cfg.phocConfig then pkgs.writeText "phoc.ini" cfg.phocConfig
       else pkgs.writeText "phoc.ini" (renderPhocConfig cfg.phocConfig);
+
+    services.geoclue2.appConfig."sm.puri.Phosh" = {
+      isAllowed = true;
+      isSystem = true;
+    };
   };
 }
diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index e9ec787e5ada..be480e493aca 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -10,7 +10,7 @@ let
 
   cfg = config.services.geoclue2;
 
-  defaultWhitelist = [ "gnome-shell" "io.elementary.desktop.agent-geoclue2" ];
+  defaultWhitelist = [ "gnome-shell" "io.elementary.desktop.agent-geoclue2" "sm.puri.Phosh" ];
 
   appConfigModule = types.submodule ({ name, ... }: {
     options = {
