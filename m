From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hedgedoc service broken
Date: Sun, 26 Jun 2022 10:13:19 +0000
Message-ID: <179169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179169
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The hedgedoc systemd service is broken since becff585796094f75d0ccbe1df5418ef873897ac.

### Steps To Reproduce
Steps to reproduce the behavior:
1. systemctl start hedgedoc

### Screenshots
```
Jun 25 19:16:19 services systemd[1]: Starting HedgeDoc Service...
Jun 25 19:16:19 services systemd[1431]: hedgedoc.service: Failed to set up mount namespacing: /run/systemd/unit-root/var/lib/hedgedoc/uploads: No such file or directory
Jun 25 19:16:19 services systemd[1431]: hedgedoc.service: Failed at step NAMESPACE spawning /nix/store/zw6fbfhjdnmqkzxgdg0vqlh55ydn79s6-unit-script-hedgedoc-pre-start/bin/hedgedoc-pre-start: No such file or directory
Jun 25 19:16:19 services systemd[1]: hedgedoc.service: Control process exited, code=exited, status=226/NAMESPACE
Jun 25 19:16:19 services systemd[1]: hedgedoc.service: Failed with result 'exit-code'.
Jun 25 19:16:19 services systemd[1]: Failed to start HedgeDoc Service.
```
### Additional context
Opened #179168 to revert #177536.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.6, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.11pre312972.a51aa6523bd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179169
