From: "Emil Karlson" <jekarlson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/security/pam.nix: add enableSSHAgentAuthPaths
Date: Fri, 30 Oct 2020 21:09:29 +0000
Message-ID: <102187.patch.adfc35701fba@nixpkgs.nixlore.dev>
In-Reply-To: <102187@nixpkgs.nixlore.dev>
References: <102187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102187/commits/adfc35701fbaae0ade19a691209b25f3af7285c7
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This defining sshAgentAuthPaths is useful, if sudo is
being used by authenticating as the user and not
as root as is the default as user could normally just
edit the ~/.ssh/authorized_keys to get access as root.

Allow specifying sshAgentAuth without
security.pam.enableSSHAgentAuth as there is no reason
not to allow it.
---
 nixos/modules/security/pam.nix  | 13 +++++++++++--
 nixos/modules/security/sudo.nix |  2 +-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a517f9e51ce1..c3932554cc40 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -152,6 +152,15 @@ let
         '';
       };
 
+      sshAgentAuthPaths = mkOption {
+        default = ["~/.ssh/authorized_keys" "~/.ssh/authorized_keys2" "/etc/ssh/authorized_keys.d/%u"];
+        example = ["/etc/ssh/authorized_keys.d/%u"];
+        type = types.listOf types.str;
+        description = ''
+          Paths to search for authorized keys for sshAgentAuth.
+        '';
+      };
+
       duoSecurity = {
         enable = mkOption {
           default = false;
@@ -395,8 +404,8 @@ let
               "auth required pam_wheel.so use_uid"}
           ${optionalString cfg.logFailures
               "auth required pam_tally.so"}
-          ${optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth)
-              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=~/.ssh/authorized_keys:~/.ssh/authorized_keys2:/etc/ssh/authorized_keys.d/%u"}
+          ${optionalString cfg.sshAgentAuth
+              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${lib.concatStringsSep ":" cfg.sshAgentAuthPaths}"}
           ${optionalString cfg.fprintAuth
               "auth sufficient ${pkgs.fprintd}/lib/security/pam_fprintd.so"}
           ${let p11 = config.security.pam.p11; in optionalString cfg.p11Auth
diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index cc3ff3d11b91..501d48ef6711 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -223,7 +223,7 @@ in
 
     environment.systemPackages = [ sudo ];
 
-    security.pam.services.sudo = { sshAgentAuth = true; };
+    security.pam.services.sudo = lib.optionalAttrs config.security.pam.enableSSHAgentAuth { sshAgentAuth = true; };
 
     environment.etc.sudoers =
       { source =
