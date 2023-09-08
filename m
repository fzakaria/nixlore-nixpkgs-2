From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/security/pam: add authorizedKeysFiles option for pam_ssh_agent_auth
Date: Fri, 08 Sep 2023 23:02:54 +0000
Message-ID: <254121.patch.8d430eb09b3a@nixpkgs.nixlore.dev>
In-Reply-To: <254121@nixpkgs.nixlore.dev>
References: <254121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254121/commits/8d430eb09b3a36fd30db79ebd5aa26925053844c
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current default allows privilege escalation because a process
running as a user can add its own key to the user-writable
authorized_keys file.

This adds an option to configure the authorized keys files for
pam_ssh_agent_auth separately from openssh. The default is only the
/etc/ssh/authorized_keys.d/%u path which is not user-writable.

Since existing users may rely on keys in user-writable files for access
to their system, the option has been renamed so that users are prompted
with upgrade instructions.

Fixes #31611
---
 .../manual/release-notes/rl-2311.section.md   | 14 +++++
 nixos/modules/security/pam.nix                | 52 +++++++++++++++++--
 2 files changed, 61 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index e30baa9329f6..e868917296bb 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -189,6 +189,20 @@
 
 - The `hail` NixOS module was removed, as `hail` was unmaintained since 2017.
 
+- The `security.pam.enableSSHAgentAuth` option has been renamed and defaults changed. **To prevent being locked out of your system, read the following carefully:**
+
+  The sshAgentAuth module no longer reads authorized keys files from the same locations as configured for openssh. The new default looks only in `/etc/ssh/authorized_keys.d/<username>` which is automatically populated by the `users.users.<username>.openssh.authorizedKeys.keys` option.
+
+  If you set public keys anywhere else (e.g. `~/.ssh/authorized_keys`) or you changed services.openssh.authorizedKeysFiles from its default, then you should do one of the following:
+
+    1. (Recommended) Configure your user's public keys declaratively with the `users.users.<username>.openssh.authorizedKeys.keys` option.
+
+    2. Configure `security.pam.sshAgentAuth.authorizedKeysFiles` with paths to your authorized keys. Read the option description carefully to prevent privilege escalation attacks.
+
+  If you already configure your public keys declaratively, you don't need to change them.
+
+  Once you have completed the above instructions, you can re-enable SSH agent auth by setting the `security.pam.sshAgentAuth.enable` option.
+
 ## Other Notable Changes {#sec-release-23.11-notable-changes}
 
 - The Cinnamon module now enables XDG desktop integration by default. If you are experiencing collisions related to xdg-desktop-portal-gtk you can safely remove `xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];` from your NixOS configuration.
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index a431817fe1bb..babcec809dde 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -526,8 +526,8 @@ let
           optionalString cfg.mysqlAuth ''
             auth sufficient ${pkgs.pam_mysql}/lib/security/pam_mysql.so config_file=/etc/security/pam_mysql.conf
           '' +
-          optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth) ''
-            auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${lib.concatStringsSep ":" config.services.openssh.authorizedKeysFiles}
+          optionalString (config.security.pam.sshAgentAuth.enable && cfg.sshAgentAuth) ''
+            auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${lib.concatStringsSep ":" config.security.pam.sshAgentAuth.authorizedKeysFiles}
           '' +
           (let p11 = config.security.pam.p11; in optionalString cfg.p11Auth ''
             auth ${p11.control} ${pkgs.pam_p11}/lib/security/pam_p11.so ${pkgs.opensc}/lib/opensc-pkcs11.so
@@ -843,6 +843,31 @@ in
 
   imports = [
     (mkRenamedOptionModule [ "security" "pam" "enableU2F" ] [ "security" "pam" "u2f" "enable" ])
+    (mkRemovedOptionModule [ "security" "pam" "enableSSHAgentAuth" ] ''
+      TO PREVENT BEING LOCKED OUT OF YOUR SYSTEM, READ THE FOLLOWING CAREFULLY:
+
+      The sshAgentAuth module no longer reads authorized keys files from the
+      same locations as configured for openssh. The new default looks only in
+      /etc/ssh/authorized_keys.d/<username> which is automatically populated by
+      the users.users.<username>.openssh.authorizedKeys.keys option.
+
+      If you set public keys anywhere else (e.g. ~/.ssh/authorized_keys) or you
+      changed services.openssh.authorizedKeysFiles from its default, then you
+      should do one of the following:
+
+        1. (Recommended) Configure your user's public keys declaratively with
+           the users.users.<username>.openssh.authorizedKeys.keys option.
+
+        2. Configure security.pam.sshAgentAuth.authorizedKeysFiles with paths
+           to your authorized keys. Read the option description carefully to
+           prevent privilege escalation attacks.
+
+      If you already configure your public keys declaratively, you don't need
+      to change them.
+
+      Once you have completed the above instructions, you can re-enable SSH
+      agent auth by setting the security.pam.sshAgentAuth.enable option.
+    '')
   ];
 
   ###### interface
@@ -912,18 +937,35 @@ in
       '';
     };
 
-    security.pam.enableSSHAgentAuth = mkOption {
+    security.pam.sshAgentAuth.enable = mkOption {
       type = types.bool;
       default = false;
       description =
         lib.mdDoc ''
           Enable sudo logins if the user's SSH agent provides a key
-          present in {file}`~/.ssh/authorized_keys`.
+          present in {option}`security.pam.sshAgentAuth.authorizedKeysFiles`.
           This allows machines to exclusively use SSH keys instead of
           passwords.
         '';
     };
 
+    security.pam.sshAgentAuth.authorizedKeysFiles = mkOption {
+      type = types.listOf types.str;
+      default = [ "/etc/ssh/authorized_keys.d/%u" ];
+      description = lib.mdDoc ''
+        The paths to the authorized_keys files to use for authentication.
+
+        ::: {.warning}
+        Adding a user writable path with `~` or `%h` allows any program running
+        as a user to elevate privileges by adding a new key to the authorized
+        keys file.
+        :::
+
+        These paths are subject to certain token expansion rules.
+        See EXPANSIONS in `man pam_ssh_agent_auth` for details.
+      '';
+    };
+
     security.pam.enableOTPW = mkEnableOption (lib.mdDoc "the OTPW (one-time password) PAM module");
 
     security.pam.dp9ik = {
@@ -1433,7 +1475,7 @@ in
       optionalString (isEnabled (cfg: cfg.googleOsLoginAuthentication)) ''
         mr ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_login.so,
       '' +
-      optionalString (config.security.pam.enableSSHAgentAuth
+      optionalString (config.security.pam.sshAgentAuth.enable
                      && isEnabled (cfg: cfg.sshAgentAuth)) ''
         mr ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so,
       '' +
