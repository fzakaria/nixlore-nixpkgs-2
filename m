From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/borgbackup: Add restartSec option
Date: Wed, 30 Sep 2020 20:15:43 +0000
Message-ID: <99196.patch.683f56ef0600@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196/commits/683f56ef060054a05cdf6a74d266cebc305aae5e
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was lacking an option to specify borgbackup jobs should restart if
they failed. My remote borg repo isn't always available so setting up
weekly backups wasn't very useful. The backups failed every time so my
files were never backed up. Specifying `Restart=on-failure` and
`RestartSec=X min` should prevent spurious failures from ruining your
day when it comes time to restore your non-existent backups : )

Might need a Persistent timer for more reliability, in case system
happens to be powered down every day at the time of backup.
---
 nixos/modules/services/backup/borgbackup.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 4c9ddfe4674b..ecf38e755a99 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -93,6 +93,8 @@ let
           ++ cfg.readWritePaths
           # Borg needs write access to repo if it is not remote
           ++ optional (isLocalPath cfg.repo) cfg.repo;
+        Restart = if cfg.restartSec == null then "no" else "on-failure";
+        RestartSec = cfg.restartSec;
         PrivateTmp = cfg.privateTmp;
       };
       environment = {
@@ -317,6 +319,19 @@ in {
             example = "-u +%s";
           };
 
+          restartSec = mkOption {
+            type = with types; nullOr (either str (listOf str));
+            default = null;
+            description = ''
+              Whether and how soon a failed backup should be restarted.
+              Must be in the format described in
+              <citerefentry><refentrytitle>systemd.service</refentrytitle>
+              <manvolnum>7</manvolnum></citerefentry>.
+              If you do not want a failed backup to restart
+              automatically, use <literal>null</literal>.
+            '';
+          };
+
           startAt = mkOption {
             type = with types; either str (listOf str);
             default = "daily";
