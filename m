From: =?utf-8?q?Bla=C5=BE_Hrastnik?= <blaz@mxxn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thermald: Fix systemd service definition.
Date: Mon, 07 Dec 2020 23:29:48 +0000
Message-ID: <106297.patch.920c439915e8@nixpkgs.nixlore.dev>
In-Reply-To: <106297@nixpkgs.nixlore.dev>
References: <106297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106297/commits/920c439915e81da38be34381c6deed870d857a47
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/thermald.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
index 241490c5aae7..6be255cebf1d 100644
--- a/nixos/modules/services/hardware/thermald.nix
+++ b/nixos/modules/services/hardware/thermald.nix
@@ -39,7 +39,7 @@ in {
             --no-daemon \
             ${optionalString cfg.debug "--loglevel=debug"} \
             ${optionalString (cfg.configFile != null) "--config-file ${cfg.configFile}"} \
-            --dbus-enable
+            --dbus-enable \
             --adaptive
         '';
       };
