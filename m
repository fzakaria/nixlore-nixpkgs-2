From: "artemislena" <artemis@artemislena.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: use install for creating repo Previously, mkdir, then chown was used. install allows for using a single command, while also setting permissions right away. Also, a comment was added explaining why we are not using tmpfiles.
Date: Thu, 23 Mar 2023 18:10:48 +0000
Message-ID: <222767.patch.aec5acf40ce8@nixpkgs.nixlore.dev>
In-Reply-To: <222767@nixpkgs.nixlore.dev>
References: <222767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222767/commits/aec5acf40ce8a1bec6edc6d1e65a9a2d9bb51de3
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index bc2d79ac10ac..53d817ac4cd2 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -165,13 +165,11 @@ let
       + '' borgbackup.jobs.${name}.encryption != "none"'';
   };
 
+  # This does little more than tmpfiles, but we can't use tmpfiles because it doesn't seem to support newlines in paths
   mkRepoService = name: cfg:
     nameValuePair "borgbackup-repo-${name}" {
       description = "Create BorgBackup repository ${name} directory";
-      script = ''
-        mkdir -p ${escapeShellArg cfg.path}
-        chown ${cfg.user}:${cfg.group} ${escapeShellArg cfg.path}
-      '';
+      script = "install -d ${escapeShellArg cfg.path} -o ${cfg.user} -g ${cfg.group} -m 0700";
       serviceConfig = {
         # The service's only task is to ensure that the specified path exists
         Type = "oneshot";
