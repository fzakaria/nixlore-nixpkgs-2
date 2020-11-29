From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] security.pam.modules.sssd.strictAccess: allow customization globaly and per-service
Date: Sun, 29 Nov 2020 05:06:04 +0000
Message-ID: <105319.patch.76bce2fbf862@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/76bce2fbf862223cfb69a948170d074d1b439d74
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/modules/services/misc/sssd.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index 6f08f4d278e3..433457dfb460 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -38,12 +38,6 @@ in {
           For this to work, the <literal>ssh</literal> SSS service must be enabled in the sssd configuration.
         '';
       };
-
-      enableStrictAccess = mkOption {
-        default = false;
-        type = types.bool;
-        description = "enforce sssd access control";
-      };
     };
 
     security.pam =
@@ -66,12 +60,18 @@ in {
               Whether to include authentication against SSSD in PAM
             '';
           };
+
+          strictAccess = mkOption {
+            default = if global then false else pamModCfg.strictAccess;
+            type = types.bool;
+            description = "enforce sssd access control";
+          };
         };
 
         mkAccountConfig = svcCfg: {
           ${name} = {
             inherit path;
-            control = if cfg.enableStrictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
+            control = if svcCfg.modules.${name}.strictAccess then { default = "bad"; success = "ok"; user_unknown = "ignore"; } else "sufficient";
             order = 3000;
           };
         };
