From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable oomd by default
Date: Thu, 02 Dec 2021 19:25:38 +0000
Message-ID: <142149.c984933026@nixpkgs.nixlore.dev>
In-Reply-To: <142149@nixpkgs.nixlore.dev>
References: <142149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142149#issuecomment-984933026
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with
```nix
  systemd = {
    package = (pkgs.systemd.override { withOomd = true; });
    additionalUpstreamSystemUnits = [ "dbus-org.freedesktop.oom1.service" "systemd-oomd.service" ];
    services.systemd-oomd = {
      wantedBy = [ "multi-user.target" ];
    };
  };

  users.users.systemd-oom = {
    group = "systemd-oom";
    isSystemUser = true;
  };
  users.groups.systemd-oom = { };
```

`systemd-run --user tail /dev/zero`

```
kernel: oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=user.slice,mems_allowed=0,global_oom,task_memcg=/user.slice/user-1000.slice/user@1000.service/app.slice/run-r5bda2dc9204b4a47a8c186266be2e133.service,task=/run/current-sy,pid=132040,uid=1000
kernel: Out of memory: Killed process 132040 (/run/current-sy) total-vm:51597328kB, anon-rss:25922220kB, file-rss:4kB, shmem-rss:0kB, UID:1000 pgtables:100604kB oom_score_adj:0
systemd[1]: user@1000.service: A process of this unit has been killed by the OOM killer.
systemd[3862]: run-r5bda2dc9204b4a47a8c186266be2e133.service: A process of this unit has been killed by the OOM killer.
kernel: oom_reaper: reaped process 132040 (/run/current-sy), now anon-rss:0kB, file-rss:0kB, shmem-rss:0kB
systemd[3862]: run-r5bda2dc9204b4a47a8c186266be2e133.service: Main process exited, code=killed, status=9/KILL
systemd[3862]: run-r5bda2dc9204b4a47a8c186266be2e133.service: Failed with result 'oom-kill'.
systemd[3862]: run-r5bda2dc9204b4a47a8c186266be2e133.service: Consumed 54.620s CPU time.
```
