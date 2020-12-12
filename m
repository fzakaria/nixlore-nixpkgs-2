From: "gtorrico" <gtorrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme service fails at step NAMESPACE spawning
Date: Sat, 12 Dec 2020 22:46:36 +0000
Message-ID: <103121.c743915926@nixpkgs.nixlore.dev>
In-Reply-To: <103121@nixpkgs.nixlore.dev>
References: <103121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103121#issuecomment-743915926
X-GitHub-Login: gtorrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the same error and running the `systemd-tmpfiles --create` command does not fix the issue.

Here is a log. The root cause seems to be trying to read the `oom_kill field` error on the first line:

```
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Failed to read oom_kill field of memory.events cgroup attribute: No such file or directory
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Child 11115 belongs to acme-example.org.service.
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Main process exited, code=exited, status=226/NAMESPACE
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Failed with result 'exit-code'.
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Service will not restart (restart setting)
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Changed start -> failed
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Job 13372 acme-example.org.service/start finished, result=failed
Dec 12 17:38:19 localhost systemd[1]: Failed to start Renew ACME certificate for example.org.
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Unit entered failed state.
Dec 12 17:38:19 localhost systemd[1]: acme-example.org.service: Consumed 787us CPU time, no IP traffic.
Dec 12 17:42:49 localhost systemd[1]: acme-example.org.service: Changed failed -> dead
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Installed new job acme-example.org.service/start as 14205
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: cgroup-compat: Applying [Startup]IOWeight=100 as [Startup]BlockIOWeight=500
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Failed to set 'blkio.weight' attribute on '/system.slice/acme-example.org.service' to '500': No such file or directory
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Passing 0 fds to service
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: About to execute: /nix/store/6gc4smw6raih3wy6si07aqd0q9cpls2m-unit-script-acme-example.org-start/bin/acme-example.org-start
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Forked /nix/store/6gc4smw6raih3wy6si07aqd0q9cpls2m-unit-script-acme-example.org-start/bin/acme-example.org-start as 11630
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Changed dead -> start
Dec 12 17:42:50 localhost systemd[1]: Starting Renew ACME certificate for example.org...
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: User lookup succeeded: uid=998 gid=60
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Failed to read oom_kill field of memory.events cgroup attribute: No such file or directory
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Child 11630 belongs to acme-example.org.service.
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Main process exited, code=exited, status=226/NAMESPACE
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Failed with result 'exit-code'.
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Service will not restart (restart setting)
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Changed start -> failed
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Job 14205 acme-example.org.service/start finished, result=failed
Dec 12 17:42:50 localhost systemd[1]: Failed to start Renew ACME certificate for example.org.
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Unit entered failed state.
Dec 12 17:42:50 localhost systemd[1]: acme-example.org.service: Consumed 915us CPU time, no IP traffic.
```

BTW here is the relevant ACME configuration:
```
security.acme = {
  acceptTerms = true;
  email = "adminstrator@example.org";
  certs."example.org" = {
    domain="*.example.org";
    dnsProvider = "namecheap";
    credentialsFile = "/etc/namecheap-creds";
    group = "nginx";
  };
};
```
