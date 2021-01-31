From: "Milan Svoboda" <milan.svoboda@centrum.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: add randomizedDelaySec and persistent options
Date: Sun, 31 Jan 2021 12:38:03 +0000
Message-ID: <111458.patch.e762478e9c3a@nixpkgs.nixlore.dev>
In-Reply-To: <111458@nixpkgs.nixlore.dev>
References: <111458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111458/commits/e762478e9c3a07088f9111b0bf52032b8a0099b0
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2103.xml   |  7 ++++
 nixos/modules/services/backup/borgbackup.nix | 40 ++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index f33b4ef919f0..102dbc9922c5 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -666,6 +666,13 @@ self: super:
      <varname>services.restic</varname> now uses a dedicated cache directory for every backup defined in <varname>services.restic.backups</varname>. The old global cache directory, <literal>/root/.cache/restic</literal>, is now unused and can be removed to free up disk space.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The borgbackup service now accepts randomizedDelaySec (default: 0) and persistent (default: true) parameters.
+     By default borgbackup will now run immediately if it would have been triggered at least
+     once during the time when the timer was inactive.
+    </para>
+   </listitem>
   </itemizedlist>
  </section>
 </section>
diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index be661b201f0d..52f0083479d8 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -68,6 +68,14 @@ let
       { BORG_PASSPHRASE = passphrase; }
     else { };
 
+  mkBackupTimer = name: cfg:
+    nameValuePair "borgbackup-job-${name}" {
+      timerConfig = {
+        RandomizedDelaySec = cfg.randomizedDelaySec;
+        Persistent = cfg.persistent;
+      };
+    };
+
   mkBackupService = name: cfg:
     let
       userHome = config.users.users.${cfg.user}.home;
@@ -292,6 +300,35 @@ in {
             '';
           };
 
+          randomizedDelaySec = mkOption {
+            default = "0";
+            type = types.str;
+            example = "45min";
+            description = ''
+              Add a randomized delay before each backup run.
+              The delay will be chosen between zero and this value.
+              This value must be a time span in the format specified by
+              <citerefentry><refentrytitle>systemd.time</refentrytitle>
+              <manvolnum>7</manvolnum></citerefentry>
+            '';
+          };
+
+          persistent = mkOption {
+            default = true;
+            type = types.bool;
+            example = false;
+            description = ''
+              Takes a boolean argument. If true, the time when the service
+              unit was last triggered is stored on disk. When the timer is
+              activated, the service unit is triggered immediately if it
+              would have been triggered at least once during the time when
+              the timer was inactive. Such triggering is nonetheless
+              subject to the delay imposed by RandomizedDelaySec=. This is
+              useful to catch up on missed runs of the service when the
+              system was powered down.
+            '';
+          };
+
           user = mkOption {
             type = types.str;
             description = ''
@@ -668,6 +705,9 @@ in {
         # A repo named "foo" is mapped to systemd.services.borgbackup-repo-foo
         // mapAttrs' mkRepoService repos;
 
+      systemd.timers =
+        mapAttrs' mkBackupTimer jobs;
+
       users = mkMerge (mapAttrsToList mkUsersConfig repos);
 
       environment.systemPackages = with pkgs; [ borgbackup ] ++ (mapAttrsToList mkBorgWrapper jobs);
