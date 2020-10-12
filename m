From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: add backup job runtimeLimit option
Date: Mon, 12 Oct 2020 01:40:44 +0000
Message-ID: <100286.patch.3c3dd1ae2ead@nixpkgs.nixlore.dev>
In-Reply-To: <100286@nixpkgs.nixlore.dev>
References: <100286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100286/commits/3c3dd1ae2ead4d8c7997e45bce7fb31a063c519d
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option controlling the maximum runtime duration of backup
jobs in order to prevent silent failures through indefinite hanging.
The service is now put into an explicit failed state if this limit is
exceeded.
---
 nixos/doc/manual/release-notes/rl-2103.xml   |  9 +++++++++
 nixos/modules/services/backup/borgbackup.nix | 15 +++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
index 8c804ce0470d..68ef16f6952b 100644
--- a/nixos/doc/manual/release-notes/rl-2103.xml
+++ b/nixos/doc/manual/release-notes/rl-2103.xml
@@ -166,6 +166,15 @@
      to <package>nextcloud20</package>.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     BorgBackup jobs now have a default runtime limit set to <literal>24h</literal>
+     to prevent silent failures through indefinite hanging.
+     This can be configured through the newly introduced
+     <xref linkend="opt-services.borgbackup.jobs.<name>.runtimeLimit" /> option.
+     The limit can be removed by setting it to <literal>infinity</literal>.
+    </para>
+   </listitem>
    <listitem>
     <para>
      The setting <xref linkend="opt-services.redis.bind" /> defaults to <literal>127.0.0.1</literal> now, making Redis listen on the loopback interface only, and not all public network interfaces.
diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index be661b201f0d..54cceb124a3f 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -80,6 +80,7 @@ let
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
+        RuntimeMaxSec = cfg.runtimeLimit;
         # Only run when no other process is using CPU or disk
         CPUSchedulingPolicy = "idle";
         IOSchedulingClass = "idle";
@@ -292,6 +293,20 @@ in {
             '';
           };
 
+          runtimeLimit = mkOption {
+            type = types.str;
+            default = "24h";
+            description = ''
+              Maximum time for the backup job to run.
+              The corresponding service is terminated and put into a failure
+              state if the specified time limit is exceeded.
+              Must be in the time span format described in
+              <citerefentry><refentrytitle>systemd.time</refentrytitle>
+              <manvolnum>7</manvolnum></citerefentry>.
+              Use <literal>infinity</literal> to set no runtime limit.
+            '';
+          };
+
           user = mkOption {
             type = types.str;
             description = ''
