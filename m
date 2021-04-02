From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/spacenavd: start as system service
Date: Fri, 02 Apr 2021 14:58:35 +0000
Message-ID: <118327.patch.295acf0460aa@nixpkgs.nixlore.dev>
In-Reply-To: <118327@nixpkgs.nixlore.dev>
References: <118327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118327/commits/295acf0460aae74bb9ebd999f639348a2f3c13bb
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the configuration supported by upstream.
---
 nixos/modules/services/hardware/spacenavd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
index 7afae76cc4fb..cecc4d6f029b 100644
--- a/nixos/modules/services/hardware/spacenavd.nix
+++ b/nixos/modules/services/hardware/spacenavd.nix
@@ -13,7 +13,7 @@ in {
   };
 
   config = mkIf cfg.enable {
-    systemd.user.services.spacenavd = {
+    systemd.services.spacenavd = {
       description = "Daemon for the Spacenavigator 6DOF mice by 3Dconnexion";
       after = [ "syslog.target" ];
       wantedBy = [ "graphical.target" ];
