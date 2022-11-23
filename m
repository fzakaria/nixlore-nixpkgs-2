From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Wed, 23 Nov 2022 07:04:11 +0000
Message-ID: <202408.c1324631131@nixpkgs.nixlore.dev>
In-Reply-To: <202408@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#issuecomment-1324631131
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you change ID in systemd logs? Example:
```diff
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 87079922a38..020a056a3a4 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -105,7 +105,7 @@ let
   sidekiqUnits = lib.attrsets.mapAttrs' (name: processCfg:
     lib.nameValuePair "mastodon-sidekiq-${name}" (let
       jobClassArgs = lib.concatStringsSep " " (builtins.map (c: "-q ${c}") processCfg.jobClasses);
-      jobClassLabel = lib.concatStringsSep " " ([""] ++ processCfg.jobClasses);
+      jobClassLabel = lib.concatStringsSep "-" ([""] ++ processCfg.jobClasses);
       threads = toString (if processCfg.threads == null then cfg.sidekiqThreads else processCfg.threads);
     in {
       after = [ "network.target" "mastodon-init-dirs.service" ]
@@ -126,6 +126,7 @@ let
         RestartSec = 20;
         EnvironmentFile = "/var/lib/mastodon/.secrets_env";
         WorkingDirectory = cfg.package;
+        SyslogIdentifier = "mastodon-sidekiq${jobClassLabel}";
         # System Call Filtering
         SystemCallFilter = [ ("~" + lib.concatStringsSep " " systemCallsList) "@chown" "pipe" "pipe2" ];
       } // cfgService;
@@ -618,6 +619,7 @@ in {
       serviceConfig = {
         Type = "oneshot";
         WorkingDirectory = cfg.package;
+        SyslogIdentifier = "mastodon-init-dirs";
         # System Call Filtering
         SystemCallFilter = [ ("~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ])) "@chown" "pipe" "pipe2" ];
       } // cfgService;
@@ -662,6 +664,7 @@ in {
         Type = "oneshot";
         EnvironmentFile = "/var/lib/mastodon/.secrets_env";
         WorkingDirectory = cfg.package;
+        SyslogIdentifier = "mastodon-init-db";
         # System Call Filtering
         SystemCallFilter = [ ("~" + lib.concatStringsSep " " (systemCallsList ++ [ "@resources" ])) "@chown" "pipe" "pipe2" ];
       } // cfgService;
@@ -690,6 +693,7 @@ in {
         RestartSec = 20;
         EnvironmentFile = "/var/lib/mastodon/.secrets_env";
         WorkingDirectory = cfg.package;
+        SyslogIdentifier = "mastodon-streaming";
         # Runtime directory and mode
         RuntimeDirectory = "mastodon-streaming";
         RuntimeDirectoryMode = "0750";
@@ -717,6 +721,7 @@ in {
         RestartSec = 20;
         EnvironmentFile = "/var/lib/mastodon/.secrets_env";
         WorkingDirectory = cfg.package;
+        SyslogIdentifier = "mastodon-web";
         # Runtime directory and mode
         RuntimeDirectory = "mastodon-web";
         RuntimeDirectoryMode = "0750";
@@ -732,6 +737,8 @@ in {
       serviceConfig = {
         Type = "oneshot";
         EnvironmentFile = "/var/lib/mastodon/.secrets_env";
+        WorkingDirectory = cfg.package;
+        SyslogIdentifier = "mastodon-media-auto-remove";
       } // cfgService;
       script = let
         olderThanDays = toString cfg.mediaAutoRemove.olderThanDays;

```
Result:
```
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.071Z pid=9745 tid=29ix INFO: queueing Scheduler::SuspendedUserCleanupScheduler (suspended_user_cleanup_scheduler)
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.072Z pid=9745 tid=29hh INFO: queueing Scheduler::AccountsStatusesCleanupScheduler (accounts_statuses_cleanup_scheduler)
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.072Z pid=9745 tid=295h class=Scheduler::SuspendedUserCleanupScheduler jid=6497e7d20c9c88bc1c7d377c INFO: start
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.073Z pid=9745 tid=29hh uniquejobs=client until_executed=uniquejobs:267f7fbd35656df9e831cbd0bf6b5ed0 DEBUG: Executed queue.lua in 1ms
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.074Z pid=9745 tid=29hh uniquejobs=client until_executed=uniquejobs:267f7fbd35656df9e831cbd0bf6b5ed0 DEBUG: Executed lock.lua in 0ms
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.075Z pid=9745 tid=29il class=Scheduler::AccountsStatusesCleanupScheduler jid=ab74fff671f652b16c9762ee INFO: start
example mastodon-sidekiq[9745]:   AccountDeletionRequest Load (2.8ms)  SELECT "account_deletion_requests".* FROM "account_deletion_requests" ORDER BY "account_deletion_requests"."id" ASC LIMIT $1  [["LIMIT", 10]]
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.079Z pid=9745 tid=295h class=Scheduler::SuspendedUserCleanupScheduler jid=6497e7d20c9c88bc1c7d377c elapsed=0.007 INFO: done
example mastodon-sidekiq[9745]:   AccountStatusesCleanupPolicy Load (0.3ms)  SELECT "account_statuses_cleanup_policies".* FROM "account_statuses_cleanup_policies" WHERE "account_statuses_cleanup_policies"."enabled" = $1 ORDER BY "account_statuses_cleanup_policies"."id" ASC LIMIT $2  [["enabled", true], ["LIMIT", 1000]]
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.081Z pid=9745 tid=29il class=Scheduler::AccountsStatusesCleanupScheduler jid=ab74fff671f652b16c9762ee uniquejobs=server until_executed=uniquejobs:267f7fbd35656df9e831cbd0bf6b5ed0 DEBUG: Executed unlock.lua in 0ms
example mastodon-sidekiq[9745]: 2022-11-23T06:58:50.081Z pid=9745 tid=29il class=Scheduler::AccountsStatusesCleanupScheduler jid=ab74fff671f652b16c9762ee elapsed=0.007 INFO: done

example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.107Z pid=10474 tid=aoy INFO: Booted Rails 6.1.7 application in production environment
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.107Z pid=10474 tid=aoy INFO: Running in ruby 3.0.4p208 (2022-04-12 revision 3fa771dded) [x86_64-linux]
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.107Z pid=10474 tid=aoy INFO: See LICENSE and the LGPL-3.0 for licensing details.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.107Z pid=10474 tid=aoy INFO: Upgrade to Sidekiq Pro for more features and support: https://sidekiq.org
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Loading Schedule
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring scheduled_statuses_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring trends_refresh_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring trends_review_notifications_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring indexing_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring vacuum_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring follow_recommendations_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring user_cleanup_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring ip_cleanup_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring pghero_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring instance_refresh_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring accounts_statuses_cleanup_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Ignoring suspended_user_cleanup_scheduler, job's queue is not enabled.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.112Z pid=10474 tid=aoy INFO: Schedules Loaded
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.113Z pid=10474 tid=aoy DEBUG: Executed update_version.lua in 1ms
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.114Z pid=10474 tid=aoy uniquejobs=upgrade_locks INFO: Skipping upgrade because uniquejobs:dead has been set
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.114Z pid=10474 tid=aoy uniquejobs=reaper INFO: Starting Reaper
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.115Z pid=10474 tid=aoy DEBUG: Client Middleware: SidekiqUniqueJobs::Middleware::Client
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.115Z pid=10474 tid=aoy DEBUG: Server Middleware: Mastodon::SidekiqMiddleware, SidekiqUniqueJobs::Middleware::Server
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.115Z pid=10474 tid=aoy DEBUG: Sidekiq
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.118Z pid=10474 tid=29xm uniquejobs=reaper INFO: Nothing to delete; exiting.
example mastodon-sidekiq-ingress[10474]: 2022-11-23T07:00:11.122Z pid=10474 tid=29xm uniquejobs=reaper INFO: Nothing to delete; exiting.
```
You have an extra space on this line:
```
    sidekiqUnits = lib.attrsets.mapAttrs' (name: processCfg: 
```
