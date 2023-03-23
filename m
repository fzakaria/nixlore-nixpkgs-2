From: "artemislena" <artemis@artemislena.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/borgbackup: use tmpfiles rules for repos Previously, an individual systemd service was generated for each repo, but that seems a bit overkill given systemd already has a service (systemd-tmpfiles-setup.service) for setting up file system objects with ownership and permissions.
Date: Thu, 23 Mar 2023 01:17:37 +0000
Message-ID: <222635.patch.ae8c9d6b42f1@nixpkgs.nixlore.dev>
In-Reply-To: <222635@nixpkgs.nixlore.dev>
References: <222635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222635/commits/ae8c9d6b42f14ad90a23fbf8833a1098e41b59d5
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 25 ++++++--------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index bc2d79ac10ac..d950ece31473 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -165,19 +165,8 @@ let
       + '' borgbackup.jobs.${name}.encryption != "none"'';
   };
 
-  mkRepoService = name: cfg:
-    nameValuePair "borgbackup-repo-${name}" {
-      description = "Create BorgBackup repository ${name} directory";
-      script = ''
-        mkdir -p ${escapeShellArg cfg.path}
-        chown ${cfg.user}:${cfg.group} ${escapeShellArg cfg.path}
-      '';
-      serviceConfig = {
-        # The service's only task is to ensure that the specified path exists
-        Type = "oneshot";
-      };
-      wantedBy = [ "multi-user.target" ];
-    };
+  mkRepoTmpfilesRule = cfg:
+    "d ${cfg.path} 0700 ${cfg.user} ${cfg.group}";
 
   mkAuthorizedKey = cfg: appendOnly: key:
     let
@@ -747,11 +736,11 @@ in {
 
       system.activationScripts = mapAttrs' mkActivationScript jobs;
 
-      systemd.services =
-        # A job named "foo" is mapped to systemd.services.borgbackup-job-foo
-        mapAttrs' mkBackupService jobs
-        # A repo named "foo" is mapped to systemd.services.borgbackup-repo-foo
-        // mapAttrs' mkRepoService repos;
+      # A job named "foo" is mapped to systemd.services.borgbackup-job-foo
+      systemd.services = mapAttrs' mkBackupService jobs;
+
+      # A repo is mapped to a corresponding tmpfiles rule
+      systemd.tmpfiles.rules = map mkRepoTmpfilesRule (attrValues repos);
 
       # A job named "foo" is mapped to systemd.timers.borgbackup-job-foo
       # only generate the timer if interval (startAt) is set
