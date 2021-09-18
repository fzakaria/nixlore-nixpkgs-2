From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unbound: remove symlink /etc/unbound/unbound.conf
Date: Sat, 18 Sep 2021 08:33:55 +0000
Message-ID: <138379.patch.4fc29708a33f@nixpkgs.nixlore.dev>
In-Reply-To: <138379@nixpkgs.nixlore.dev>
References: <138379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138379/commits/4fc29708a33f75774fed85bd989300957cb6dd1f
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unbound.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index 6d7178047ea8..26f1f7247c94 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -215,8 +215,6 @@ in {
       networkmanager.dns = "unbound";
     };
 
-    environment.etc."unbound/unbound.conf".source = confFile;
-
     systemd.services.unbound = {
       description = "Unbound recursive Domain Name Server";
       after = [ "network.target" ];
@@ -234,12 +232,8 @@ in {
         ''}
       '';
 
-      restartTriggers = [
-        confFile
-      ];
-
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/unbound -p -d -c /etc/unbound/unbound.conf";
+        ExecStart = "${cfg.package}/bin/unbound -p -d -c ${confFile}";
         ExecReload = "+/run/current-system/sw/bin/kill -HUP $MAINPID";
 
         NotifyAccess = "main";
