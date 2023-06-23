From: "Vince van Oosten" <techhazard@codeforyouand.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] move duplicate checks to new boolean variables
Date: Fri, 23 Jun 2023 00:16:24 +0000
Message-ID: <239268.patch.20e35cc46719@nixpkgs.nixlore.dev>
In-Reply-To: <239268@nixpkgs.nixlore.dev>
References: <239268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239268/commits/20e35cc46719a8b02350ccf702f9ccec896c8da4
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index 595ae55fb626..3e97fd96fe46 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -39,8 +39,12 @@ let
         ${cfg.down}
       '';
 
-      upScriptOption = optionalString (cfg.up != "" || cfg.updateResolvConf) "up ${pkgs.writeShellScript "openvpn-${name}-up" upScript}";
-      downScriptOption = optionalString (cfg.down != "" || cfg.updateResolvConf) "down ${pkgs.writeShellScript "openvpn-${name}-down" downScript}";
+      hasUpScript = (cfg.up != "");
+      hasDownScript = (cfg.down != "");
+
+
+      upScriptOption = optionalString (hasUpScript || cfg.updateResolvConf) "up ${pkgs.writeShellScript "openvpn-${name}-up" upScript}";
+      downScriptOption = optionalString (hasDownScript || cfg.updateResolvConf) "down ${pkgs.writeShellScript "openvpn-${name}-down" downScript}";
 
       authUserPassUnsafeOption = optionalString (cfg.authUserPass != null) "auth-user-pass ${pkgs.writeText "openvpn-credentials-${name}" ''
             ${cfg.authUserPass.username}
@@ -54,7 +58,7 @@ let
       configFile = pkgs.writeText "openvpn-config-${name}"
         ''
           errors-to-stderr
-          ${optionalString (cfg.up != "" || cfg.down != "" || cfg.updateResolvConf) "script-security 2"}
+          ${optionalString (hasUpScript || hasDownScript || cfg.updateResolvConf) "script-security 2"}
           ${cfg.config}
           ${upScriptOption}
           ${downScriptOption}
