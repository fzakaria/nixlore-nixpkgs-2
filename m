From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prometheus "Failed to create directory for logging active queries" error
Date: Thu, 10 Nov 2022 17:06:36 +0000
Message-ID: <200556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200556
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I enabled the prometheus service on my NixOS machine and kept getting the following error:

```
f2891hfg46hfy2n0c-prometheus.yml-checkconfig-checked   --web.listen-address=0.0.0.0:10020   --alertmanager.notification-queue-capacity=10000
ts=2022-11-10T17:01:36.948Z caller=main.go:495 level=info msg="No time or size retention was set so using the default time retention" duration=15d
ts=2022-11-10T17:01:36.948Z caller=main.go:539 level=info msg="Starting Prometheus Server" mode=server version="(version=2.38.0, branch=unknown, revision=unknown)"
ts=2022-11-10T17:01:36.948Z caller=main.go:544 level=info build_context="(go=go1.19.3, user=nix@nixpkgs, date=unknown)"
ts=2022-11-10T17:01:36.948Z caller=main.go:545 level=info host_details="(Linux 5.15.77 #1-NixOS SMP Thu Nov 3 14:59:20 UTC 2022 x86_64 teresa (none))"
ts=2022-11-10T17:01:36.949Z caller=main.go:546 level=info fd_limits="(soft=524288, hard=524288)"
ts=2022-11-10T17:01:36.949Z caller=main.go:547 level=info vm_limits="(soft=unlimited, hard=unlimited)"
ts=2022-11-10T17:01:36.955Z caller=query_logger.go:112 level=error component=activeQueryTracker msg="Failed to create directory for logging active queries"
ts=2022-11-10T17:01:36.967Z caller=query_logger.go:90 level=error component=activeQueryTracker msg="Error opening query log file" file=/var/lib/prometheus2/data/queries.active err="open /var/lib/prometheus2/data/queries.active: permission denied"
panic: Unable to create mmap-ed active query log
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.prometheus.enable = true` on your configuration.
2. See it not starting and erroring in a loop.

### Expected behavior
Prometheus should start right away.

### Additional context
It seems to be known issue based on https://github.com/prometheus/prometheus/issues/5976. I did a dirty workaround running the following commands:
```sh
$ chown -R prometheus:prometheus /var/lib/prometheus2
$ chmod -R 777 /var/lib/prometheus2
```

### Notify maintainers
@Ma27 @pennae 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.77, NixOS, 22.11 (Raccoon), 22.11.20221108.0932685`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/1rckgx312r5l2rmfbavm38d5i64w7yc2-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200556
