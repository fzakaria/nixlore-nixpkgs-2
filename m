From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: configure init service only if systemService is enabled
Date: Thu, 18 May 2023 20:40:24 +0000
Message-ID: <232705.patch.ef94fa6958e0@nixpkgs.nixlore.dev>
In-Reply-To: <232705@nixpkgs.nixlore.dev>
References: <232705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232705/commits/ef94fa6958e042fb30ff01796e3e3d82cc3dd95a
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 688f46c4492a..d5448504d073 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -615,7 +615,7 @@ in {
           ];
         };
       };
-      syncthing-init = mkIf (cfg.settings != {}) {
+      syncthing-init = mkIf (cfg.settings != {} && cfg.systemService) {
         description = "Syncthing configuration updater";
         requisite = [ "syncthing.service" ];
         after = [ "syncthing.service" ];
