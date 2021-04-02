From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] nixos/thermald: add adaptive mode
Date: Fri, 02 Apr 2021 16:26:03 +0000
Message-ID: <118337.patch.659dd335505b@nixpkgs.nixlore.dev>
In-Reply-To: <118337@nixpkgs.nixlore.dev>
References: <118337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118337/commits/659dd335505b2f364637b656a8c62b997d3b0ac9
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thermald >=2.3 supports the adaptive DPTF mode, in conjunction with
kernel 5.8.

NixOS 20.09 has 2.2, but this is useful for people that replace the
package with the later version, which is sometimes needed to do anyways.

(cherry picked from commit 0aaa5addfb8ad428bc31c23da24fea8996f853ca)
---
 nixos/modules/services/hardware/thermald.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
index ecb529e9bf01..b7be0e89d0c6 100644
--- a/nixos/modules/services/hardware/thermald.nix
+++ b/nixos/modules/services/hardware/thermald.nix
@@ -23,6 +23,15 @@ in {
         default = null;
         description = "the thermald manual configuration file.";
       };
+
+      adaptive = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable adaptive mode, only working on kernel versions greater than 5.8.
+          Thermald will detect this itself, safe to enable on kernel versions below 5.8.
+        '';
+      };
     };
   };
 
@@ -39,6 +48,7 @@ in {
             --no-daemon \
             ${optionalString cfg.debug "--loglevel=debug"} \
             ${optionalString (cfg.configFile != null) "--config-file ${cfg.configFile}"} \
+            ${optionalString cfg.adaptive "--adaptive"} \
             --dbus-enable
         '';
       };
