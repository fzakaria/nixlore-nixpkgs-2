From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] services.openssh: remove authorizedKeysCommand*
Date: Wed, 08 Feb 2023 22:53:07 +0000
Message-ID: <215397.patch.6408a92a8fc1@nixpkgs.nixlore.dev>
In-Reply-To: <215397@nixpkgs.nixlore.dev>
References: <215397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215397/commits/6408a92a8fc104e85f842fba61690a5eeaf17e30
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not needed now that they can be set via services.openssh.settings.
If you only set services.openssh.AuthorizedKeysCommand without
its AuthorizedKeysCommandUser counterpart (the user under which to run
services.openssh.settings.AuthorizedKeysCommand), the sshd config validation will
fail. The previous default was "nobody" so if you haven't deviated from
it the migration path would be

services.openssh.settings.AuthorizedKeysCommandUser = "nobody" if not
set else or services.openssh.settings.authorizedKeysCommandUser.
---
 nixos/modules/security/google_oslogin.nix     |  4 +--
 .../services/misc/sourcehut/default.nix       | 10 +++----
 nixos/modules/services/misc/sssd.nix          |  4 +--
 .../modules/services/networking/ssh/sshd.nix  | 28 ++-----------------
 4 files changed, 10 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/security/google_oslogin.nix b/nixos/modules/security/google_oslogin.nix
index f75b4df1851a..56dd34adcea4 100644
--- a/nixos/modules/security/google_oslogin.nix
+++ b/nixos/modules/security/google_oslogin.nix
@@ -64,8 +64,8 @@ in
         exec ${package}/bin/google_authorized_keys "$@"
       '';
     };
-    services.openssh.authorizedKeysCommand = "/etc/ssh/authorized_keys_command_google_oslogin %u";
-    services.openssh.authorizedKeysCommandUser = "nobody";
+    services.openssh.settings.AuthorizedKeysCommand = "/etc/ssh/authorized_keys_command_google_oslogin %u";
+    services.openssh.settings.AuthorizedKeysCommandUser = "nobody";
   };
 
 }
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index d4391bc49e31..42486f66432d 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -770,7 +770,7 @@ in
       services.nginx.recommendedProxySettings = mkDefault true;
     })
     (mkIf (cfg.builds.enable || cfg.git.enable || cfg.hg.enable) {
-      services.openssh = {
+      services.openssh.settings = {
         # Note that sshd will continue to honor AuthorizedKeysFile.
         # Note that you may want automatically rotate
         # or link to /dev/null the following log files:
@@ -778,12 +778,10 @@ in
         # - /var/log/{build,git,hg}srht-keys
         # - /var/log/{git,hg}srht-shell
         # - /var/log/gitsrht-update-hook
-        authorizedKeysCommand = ''/etc/ssh/sourcehut/subdir/srht-dispatch "%u" "%h" "%t" "%k"'';
+        AuthorizedKeysCommand = ''/etc/ssh/sourcehut/subdir/srht-dispatch "%u" "%h" "%t" "%k"'';
         # srht-dispatch will setuid/setgid according to [git.sr.ht::dispatch]
-        authorizedKeysCommandUser = "root";
-        extraConfig = ''
-          PermitUserEnvironment SRHT_*
-        '';
+        AuthorizedKeysCommandUser = "root";
+        PermitUserEnvironment = "SRHT_*";
       };
       environment.etc."ssh/sourcehut/config.ini".source =
         settingsFormat.generate "sourcehut-dispatch-config.ini"
diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
index edd5750a4a47..9db19cdf7f23 100644
--- a/nixos/modules/services/misc/sssd.nix
+++ b/nixos/modules/services/misc/sssd.nix
@@ -153,8 +153,8 @@ in {
         exec ${pkgs.sssd}/bin/sss_ssh_authorizedkeys "$@"
       '';
     };
-    services.openssh.authorizedKeysCommand = "/etc/ssh/authorized_keys_command";
-    services.openssh.authorizedKeysCommandUser = "nobody";
+    services.openssh.settings.AuthorizedKeysCommand = "/etc/ssh/authorized_keys_command";
+    services.openssh.settings.AuthorizedKeysCommandUser = "nobody";
   })];
 
   meta.maintainers = with maintainers; [ bbigras ];
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 095c7de0b7aa..8118de1bf2eb 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -100,6 +100,8 @@ in
     (mkAliasOptionModuleMD [ "services" "openssh" "knownHosts" ] [ "programs" "ssh" "knownHosts" ])
     (mkRenamedOptionModule [ "services" "openssh" "challengeResponseAuthentication" ] [ "services" "openssh" "kbdInteractiveAuthentication" ])
 
+    (mkRenamedOptionModule [ "services" "openssh" "authorizedKeysCommand" ] [  "services" "openssh" "settings" "AuthorizedKeysCommand" ])
+    (mkRenamedOptionModule [ "services" "openssh" "authorizedKeysCommandUser" ] [  "services" "openssh" "settings" "AuthorizedKeysCommandUser" ])
     (mkRenamedOptionModule [ "services" "openssh" "kbdInteractiveAuthentication" ] [  "services" "openssh" "settings" "KbdInteractiveAuthentication" ])
     (mkRenamedOptionModule [ "services" "openssh" "passwordAuthentication" ] [  "services" "openssh" "settings" "PasswordAuthentication" ])
     (mkRenamedOptionModule [ "services" "openssh" "useDns" ] [  "services" "openssh" "settings" "UseDns" ])
@@ -254,28 +256,6 @@ in
         '';
       };
 
-      authorizedKeysCommand = mkOption {
-        type = types.str;
-        default = "none";
-        description = lib.mdDoc ''
-          Specifies a program to be used to look up the user's public
-          keys. The program must be owned by root, not writable by group
-          or others and specified by an absolute path.
-        '';
-      };
-
-      authorizedKeysCommandUser = mkOption {
-        type = types.str;
-        default = "nobody";
-        description = lib.mdDoc ''
-          Specifies the user under whose account the AuthorizedKeysCommand
-          is run. It is recommended to use a dedicated user that has no
-          other role on the host than running authorized keys commands.
-        '';
-      };
-
-
-
       settings = mkOption {
         description = lib.mdDoc "Configuration for `sshd_config(5)`.";
         default = { };
@@ -561,10 +541,6 @@ in
         ''}
         PrintMotd no # handled by pam_motd
         AuthorizedKeysFile ${toString cfg.authorizedKeysFiles}
-        ${optionalString (cfg.authorizedKeysCommand != "none") ''
-          AuthorizedKeysCommand ${cfg.authorizedKeysCommand}
-          AuthorizedKeysCommandUser ${cfg.authorizedKeysCommandUser}
-        ''}
 
         ${flip concatMapStrings cfg.hostKeys (k: ''
           HostKey ${k.path}
