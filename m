From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/restic: rcloneConfig not applied if there is no rcloneConfigFile
Date: Sun, 12 Mar 2023 17:39:11 +0000
Message-ID: <220869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220869
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using rclone with the restic service and providing the rclone configuration via `rcloneConfig`, it is not applied. See this [forum post](https://discourse.nixos.org/t/trying-to-get-backups-working-with-a-webdav-remote-using-restic-rclone/26246) providing an example of the issue.

### Steps To Reproduce

Steps to reproduce the behavior:
1. enable the restic service, set an rclone repository, and configure rclone via `rcloneConfig`
2. enable the configuration
3. try to run the restic backup

### Expected behavior

The backup should run, using the rclone repository.

Instead, the backup fails after the service emits this message:

`NOTICE: Config file "/root/.config/rclone/rclone.conf" not found - using defaults
`
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.99, NixOS, 22.11 (Raccoon), 22.11.3042.5eb98948b66`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220869
