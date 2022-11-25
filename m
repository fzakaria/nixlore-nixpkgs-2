From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Fri, 25 Nov 2022 07:12:45 +0000
Message-ID: <202408.c1327097821@nixpkgs.nixlore.dev>
In-Reply-To: <202408@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#issuecomment-1327097821
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vivlim with this configuration:
```
        sidekiqProcesses = {
          test = {
            jobClasses = [ "default" "push" "pull" "mailers" "scheduler" ];
            threads = 15;
          };
        };

```
Result:
```
systemctl status mastodon-sidekiq-test.service
● mastodon-sidekiq-test.service - Mastodon sidekiq-default-push-pull-mailers-scheduler
     Loaded: loaded (/etc/systemd/system/mastodon-sidekiq-test.service; enabled; preset: enabled)
     Active: active (running) since Fri 2022-11-25 06:22:13 UTC; 48min ago
   Main PID: 72669 (sidekiq)
         IP: 2.7M in, 4.8M out
         IO: 0B read, 1.8M written
      Tasks: 25 (limit: 4699)
     Memory: 229.1M
        CPU: 16.329s
     CGroup: /system.slice/mastodon-sidekiq-test.service
             └─72669 "sidekiq 6.5.7 ajvi1m3h9hj0720ylykgl1csmyp30aak-mastodon-4.0.2 [0 of 15 busy]"

Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]: 2022-11-25T07:10:26.321Z pid=72669 tid=vs9 INFO: queueing Scheduler::AccountsStatusesCleanupSc>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]: 2022-11-25T07:10:26.322Z pid=72669 tid=x6h class=Scheduler::SuspendedUserCleanupScheduler jid=>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]: 2022-11-25T07:10:26.323Z pid=72669 tid=vs9 uniquejobs=client until_executed=uniquejobs:267f7fb>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]: 2022-11-25T07:10:26.325Z pid=72669 tid=vs9 uniquejobs=client until_executed=uniquejobs:267f7fb>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]:   AccountDeletionRequest Load (0.4ms)  SELECT "account_deletion_requests".* FROM "account_dele>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]: 2022-11-25T07:10:26.326Z pid=72669 tid=wy1 class=Scheduler::AccountsStatusesCleanupScheduler j>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]: 2022-11-25T07:10:26.326Z pid=72669 tid=x6h class=Scheduler::SuspendedUserCleanupScheduler jid=>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]:   AccountStatusesCleanupPolicy Load (0.3ms)  SELECT "account_statuses_cleanup_policies".* FROM>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]: 2022-11-25T07:10:26.334Z pid=72669 tid=wy1 class=Scheduler::AccountsStatusesCleanupScheduler j>
Nov 25 07:10:26 example mastodon-sidekiq-default-push-pull-mailers-scheduler[72669]: 2022-11-25T07:10:26.334Z pid=72669 tid=wy1 class=Scheduler::AccountsStatusesCleanupScheduler j>
```
Is it possible to replace `sidekiq-default-push-pull-mailers-scheduler` to `sidekiq-test`
