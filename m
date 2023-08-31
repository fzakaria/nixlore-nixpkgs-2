From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: add option to configure systemd service
Date: Thu, 31 Aug 2023 23:58:26 +0000
Message-ID: <252656.patch.3219bef56fd9@nixpkgs.nixlore.dev>
In-Reply-To: <252656@nixpkgs.nixlore.dev>
References: <252656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252656/commits/3219bef56fd9697c2bc0680f8e0f256a50dcc65c
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be useful to allow configuration of the systemd service which
describes the backup job. For example setting a `LoadCredential=`
definition, or even a `ExecStartPre=` configuration (which runs a script
as root and not the backup user)
---
 nixos/modules/services/backup/borgbackup.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 3b44f097ab791..7e520d7f82cf0 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -93,7 +93,7 @@ let
             --what="sleep" \
             --why="Scheduled backup" \
         '' + backupScript;
-      serviceConfig = {
+      serviceConfig = lib.attrsets.recursiveUpdate cfg.service {
         User = cfg.user;
         Group = cfg.group;
         # Only run when no other process is using CPU or disk
@@ -356,6 +356,14 @@ in {
             '';
           };
 
+          service = mkOption {
+            type = types.attrs;
+            default = { };
+            description = lib.mdDoc ''
+              Systemd configuration specific to this job.
+            '';
+          };
+
           inhibitsSleep = mkOption {
             default = false;
             type = types.bool;
