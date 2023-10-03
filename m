From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: paperless-scheduler.service fails to start: Failed to set up mount namespacing
Date: Tue, 03 Oct 2023 16:14:19 +0000
Message-ID: <258823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258823
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My paperless-ngx install has been broken for some time; it looks like paperless-scheduler.service fails to start, which means that paperless-consumer.service and paperless-web.service can't run:
```
systemd[1]: Starting Paperless Celery Beat...
(re-start)[3839110]: paperless-scheduler.service: Failed to set up mount namespacing: /run/systemd/mount-rootfs/sys/fs/cgroup/system.slice/paperless-scheduler.service/memory.pressure: No such file or directory
(re-start)[3839110]: paperless-scheduler.service: Failed at step NAMESPACE spawning /nix/store/z7g0qz9wyrhv5qkgmaimbz5ckmv6sflz-unit-script-paperless-scheduler-pre-start/bin/paperless-scheduler-pre-start: No such file or directory
systemd[1]: paperless-scheduler.service: Control process exited, code=exited, status=226/NAMESPACE
systemd[1]: paperless-scheduler.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Paperless Celery Beat.
```
I don't have any idea at all how to debug this, sorry.

### Steps To Reproduce
Steps to reproduce the behavior: `systemctl start paperless-web.service`

### Expected behavior
paperless should work!

### Notify maintainers

paperless-ngx maintainers: @lukegb @gador @erikarvstedt @leona-ya
nixos/paperless maintainers: @erikarvstedt @Flakebi @leona-ya

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4, NixOS, 23.11 (Tapir), 23.11.20230929.f5892dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258823
