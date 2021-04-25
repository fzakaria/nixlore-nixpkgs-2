From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/borgbackup: optionally run as DynamicUser
Date: Sun, 25 Apr 2021 00:06:50 +0000
Message-ID: <120571.patch.a2bfcf153966@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571/commits/a2bfcf1539664166107e5e70c373486650b031c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting user to `null` the systemd unit uses a DynamicUser setup
with the CAP_DAC_READ_SEARCH capability, thereby being able to bypass
filesystem read and search permission checks.

To still be able to achieve privileged pre and post tasks, they are
moved into ExecStartPre and ExecStopPost respectively.

This doesn't come without breaking changes. The custom `exitStatus`
variable is being dropped in favor of the inherited `EXIT_STATUS` and
`EXIT_CODE`, that are provided by systemd itself. The exit trap itself
seems to have only been created for cleanup tasks, which are moved to
ExecStopPost, and the `exitStatus` variable, so it has been dropped
entirely.
---
 .../from_md/release-notes/rl-2111.section.xml | 19 +++++++++++
 .../manual/release-notes/rl-2111.section.md   |  3 ++
 nixos/modules/services/backup/borgbackup.nix  | 33 ++++++++++---------
 3 files changed, 39 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 27175564e9d0..0c513384f00d 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -672,6 +672,25 @@
           <literal>yambar-wayland</literal> if you are on wayland.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>borgbackup</literal> module now runs its backup
+          job with an unprivileged, dynamic user allocation, as opposed
+          to root, if no explicit
+          <link xlink:href="options.html#opt-services.borgbackup.jobs.&lt;name&gt;.user"><literal>services.borgbackup.jobs.&lt;name&gt;.user</literal></link>
+          was set. This is possible by equipping the service with a
+          capability (<literal>CAP_DAC_READ_SEARCH</literal>) that lets
+          it bypass filesystem permission checks. Its pre- and
+          post-hooks now run in <literal>ExecStartPre</literal> and
+          <literal>ExecStopPost</literal> respectively, and are not part
+          of the primary backup script anymore. They are still run as
+          root, so that certain tasks (e.g. creating snapshots) still
+          work. If you relied on the <literal>exitStatus</literal>
+          variable in your post-hook you now need to migrate to the
+          systemd provided <literal>EXIT_CODE</literal> variable
+          instead.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-21.11-notable-changes">
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 8596cea10d7e..610f75465769 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -168,6 +168,9 @@ pt-services.clipcat.enable).
 
 - The `yambar` package has been split into `yambar` and `yambar-wayland`, corresponding to the xorg and wayland backend respectively. Please switch to `yambar-wayland` if you are on wayland.
 
+- The `borgbackup` module now runs its backup job with an unprivileged, dynamic user allocation, as opposed to root, if no explicit [`services.borgbackup.jobs.<name>.user`](options.html#opt-services.borgbackup.jobs.<name>.user) was set. This is possible by equipping the service with a capability (`CAP_DAC_READ_SEARCH`) that lets it bypass filesystem permission checks.
+  Its pre- and post-hooks now run in `ExecStartPre` and `ExecStopPost` respectively, and are not part of the primary backup script anymore. They are still run as root, so that certain tasks (e.g. creating snapshots) still work. If you relied on the `exitStatus` variable in your post-hook you now need to migrate to the systemd provided `EXIT_CODE` variable instead.
+
 ## Other Notable Changes {#sec-release-21.11-notable-changes}
 
 - The setting [`services.openssh.logLevel`](options.html#opt-services.openssh.logLevel) `"VERBOSE"` `"INFO"`. This brings NixOS in line with upstream and other Linux distributions, and reduces log spam on servers due to bruteforcing botnets.
diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 18fb29fd72a5..d9d71f3ad00b 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -20,19 +20,8 @@ let
       (mapAttrsToList (x: y: "--keep-${x}=${toString y}") cfg.prune.keep);
 
   mkBackupScript = cfg: ''
-    on_exit()
-    {
-      exitStatus=$?
-      # Reset the EXIT handler, or else we're called again on 'exit' below
-      trap - EXIT
-      ${cfg.postHook}
-      exit $exitStatus
-    }
-    trap 'on_exit' INT TERM QUIT EXIT
-
     archiveName="${cfg.archiveBaseName}-$(date ${cfg.dateFormat})"
     archiveSuffix="${optionalString cfg.appendFailedSuffix ".failed"}"
-    ${cfg.preHook}
   '' + optionalString cfg.doInit ''
     # Run borg init if the repo doesn't exist yet
     if ! borg list $extraArgs > /dev/null; then
@@ -70,16 +59,26 @@ let
 
   mkBackupService = name: cfg:
     let
-      userHome = config.users.users.${cfg.user}.home;
+      userHome = if !isNull cfg.user then config.users.users.${cfg.user}.home else "/var/lib/borgbackup";
     in nameValuePair "borgbackup-job-${name}" {
       description = "BorgBackup job ${name}";
       path = with pkgs; [
         borgbackup openssh
       ];
       script = mkBackupScript cfg;
-      serviceConfig = {
+      serviceConfig = optionalAttrs (!isNull cfg.user) {
         User = cfg.user;
         Group = cfg.group;
+      } // optionalAttrs (isNull cfg.user) {
+        DynamicUser = true;
+        User = "borgbackup";
+        StateDirectory = "borgbackup";
+        AmbientCapabilities = [
+          "cap_dac_read_search"
+        ];
+      } // {
+        ExecStartPre = "+${pkgs.writeShellScript "borgbackup-pre-${name}" cfg.preHook}";
+        ExecStopPost = "+${pkgs.writeShellScript "borgbackup-post-${name}" cfg.postHook}";
         # Only run when no other process is using CPU or disk
         CPUSchedulingPolicy = "idle";
         IOSchedulingClass = "idle";
@@ -94,6 +93,8 @@ let
       environment = {
         BORG_REPO = cfg.repo;
         inherit (cfg) extraArgs extraInitArgs extraCreateArgs extraPruneArgs;
+      } // optionalAttrs (isNull cfg.user) {
+        BORG_BASE_DIR = userHome;
       } // (mkPassEnv cfg) // cfg.environment;
       inherit (cfg) startAt;
     };
@@ -294,7 +295,7 @@ in {
           };
 
           user = mkOption {
-            type = types.str;
+            type = with types; nullOr str;
             description = ''
               The user <command>borg</command> is run as.
               User or group need read permission
@@ -304,7 +305,7 @@ in {
           };
 
           group = mkOption {
-            type = types.str;
+            type = with types; nullOr str;
             description = ''
               The group borg is run as. User or group needs read permission
               for the specified <option>paths</option>.
@@ -510,7 +511,7 @@ in {
             description = ''
               Shell commands to run just before exit. They are executed
               even if a previous command exits with a non-zero exit code.
-              The latter is available as <literal>$exitStatus</literal>.
+              The latter is available as <literal>$EXIT_CODE</literal>.
             '';
             default = "";
           };
