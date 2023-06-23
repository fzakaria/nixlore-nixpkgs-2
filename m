From: "Vince van Oosten" <techhazard@codeforyouand.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] add option to use auth-user-pass with a file instead of putting credentials in plaintext in the nix store
Date: Fri, 23 Jun 2023 00:16:22 +0000
Message-ID: <239268.patch.1601276a7b9f@nixpkgs.nixlore.dev>
In-Reply-To: <239268@nixpkgs.nixlore.dev>
References: <239268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239268/commits/1601276a7b9f4444c55d4ed3a475c6266807c571
X-GitHub-Login: techhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index 249280121029..922a857f7a08 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -42,11 +42,15 @@ let
       upScriptOption = optionalString (cfg.up != "" || cfg.updateResolvConf) "up ${pkgs.writeShellScript "openvpn-${name}-up" upScript}";
 P     downScriptOption = optionalString (cfg.down != "" || cfg.updateResolvConf) "down ${pkgs.writeShellScript "openvpn-${name}-down" downScript}";
 
-      authUserPassOption = optionalString (cfg.authUserPass != null) "auth-user-pass ${pkgs.writeText "openvpn-credentials-${name}" ''
+      authUserPassUnsafeOption = optionalString (cfg.authUserPass != null) "auth-user-pass ${pkgs.writeText "openvpn-credentials-${name}" ''
             ${cfg.authUserPass.username}
             ${cfg.authUserPass.password}
       ''}";
 
+      authUserPassFileOption = optionalString (cfg.authUserPassFile != null) "auth-user-pass ${cfg.authUserPassFile}";
+
+      authUserPassOption = if (authUserPassFileOption != "") then authUserPassFileOption else authUserPassUnsafeOption;
+
       configFile = pkgs.writeText "openvpn-config-${name}"
         ''
           errors-to-stderr
@@ -183,6 +187,12 @@ in
             '';
           };
 
+          authUserPassFile = mkOption {
+            default = null;
+            description = lib.mdDoc ''Specify a file path to use as `auth-user-pass ''${authUserPass}`. File will not be included in the nix store unless you specify it as a path `authUserFile = ./myauthfile`'';
+            type = types.nullOr types.str;
+          };
+
           authUserPass = mkOption {
             default = null;
             description = lib.mdDoc ''
