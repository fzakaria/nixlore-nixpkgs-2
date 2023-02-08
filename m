From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] services.openssh: renamed authorizedKeysFiles to settings.AuthorizedKeysFiles
Date: Wed, 08 Feb 2023 22:53:08 +0000
Message-ID: <215397.patch.49e893d441c4@nixpkgs.nixlore.dev>
In-Reply-To: <215397@nixpkgs.nixlore.dev>
References: <215397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215397/commits/49e893d441c418623b3895a26717de1c1ce46bd0
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we use the `listsAsDuplicateKeys = true;` to support several values for
a single setting.
---
 .../modules/services/networking/ssh/sshd.nix  | 38 +++++++++----------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 8118de1bf2eb..387a147616dc 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -18,11 +18,11 @@ let
         else if isString   v then v
         else if true  ==   v then "yes"
         else if false ==   v then "no"
-        else if isList     v then concatStringsSep "," v
         else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
 
   # dont use the "=" operator
   settingsFormat = (pkgs.formats.keyValue {
+      listsAsDuplicateKeys = true;
       mkKeyValue = lib.generators.mkKeyValueDefault {
       mkValueString = mkValueStringSshd;
     } " ";});
@@ -100,6 +100,7 @@ in
     (mkAliasOptionModuleMD [ "services" "openssh" "knownHosts" ] [ "programs" "ssh" "knownHosts" ])
     (mkRenamedOptionModule [ "services" "openssh" "challengeResponseAuthentication" ] [ "services" "openssh" "kbdInteractiveAuthentication" ])
 
+    (mkRenamedOptionModule [ "services" "openssh" "authorizedKeysFile" ] [  "services" "openssh" "settings" "AuthorizedKeysFile" ])
     (mkRenamedOptionModule [ "services" "openssh" "authorizedKeysCommand" ] [  "services" "openssh" "settings" "AuthorizedKeysCommand" ])
     (mkRenamedOptionModule [ "services" "openssh" "authorizedKeysCommandUser" ] [  "services" "openssh" "settings" "AuthorizedKeysCommandUser" ])
     (mkRenamedOptionModule [ "services" "openssh" "kbdInteractiveAuthentication" ] [  "services" "openssh" "settings" "KbdInteractiveAuthentication" ])
@@ -240,22 +241,6 @@ in
         '';
       };
 
-      authorizedKeysFiles = mkOption {
-        type = types.listOf types.str;
-        default = [];
-        description = lib.mdDoc ''
-          Specify the rules for which files to read on the host.
-
-          This is an advanced option. If you're looking to configure user
-          keys, you can generally use [](#opt-users.users._name_.openssh.authorizedKeys.keys)
-          or [](#opt-users.users._name_.openssh.authorizedKeys.keyFiles).
-
-          These are paths relative to the host root file system or home
-          directories and they are subject to certain token expansion rules.
-          See AuthorizedKeysFile in man sshd_config for details.
-        '';
-      };
-
       settings = mkOption {
         description = lib.mdDoc "Configuration for `sshd_config(5)`.";
         default = { };
@@ -266,6 +251,22 @@ in
         type = types.submodule ({name, ...}: {
           freeformType = settingsFormat.type;
           options = {
+            AuthorizedKeysFile = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              apply = concatMapStringsSep " " toString;
+              description = lib.mdDoc ''
+                Specify the rules for which files to read on the host.
+
+                This is an advanced option. If you're looking to configure user
+                keys, you can generally use [](#opt-users.users._name_.openssh.authorizedKeys.keys)
+                or [](#opt-users.users._name_.openssh.authorizedKeys.keyFiles).
+
+                These are paths relative to the host root file system or home
+                directories and they are subject to certain token expansion rules.
+                See AuthorizedKeysFile in man sshd_config for details.
+              '';
+            };
             LogLevel = mkOption {
               type = types.enum [ "QUIET" "FATAL" "ERROR" "INFO" "VERBOSE" "DEBUG" "DEBUG1" "DEBUG2" "DEBUG3" ];
               default = "INFO"; # upstream default
@@ -515,7 +516,7 @@ in
     # These values are merged with the ones defined externally, see:
     # https://github.com/NixOS/nixpkgs/pull/10155
     # https://github.com/NixOS/nixpkgs/pull/41745
-    services.openssh.authorizedKeysFiles =
+    services.openssh.settings.AuthorizedKeysFile =
       [ "%h/.ssh/authorized_keys" "%h/.ssh/authorized_keys2" "/etc/ssh/authorized_keys.d/%u" ];
 
     services.openssh.extraConfig = mkOrder 0
@@ -540,7 +541,6 @@ in
           Subsystem sftp ${cfg.sftpServerExecutable} ${concatStringsSep " " cfg.sftpFlags}
         ''}
         PrintMotd no # handled by pam_motd
-        AuthorizedKeysFile ${toString cfg.authorizedKeysFiles}
 
         ${flip concatMapStrings cfg.hostKeys (k: ''
           HostKey ${k.path}
