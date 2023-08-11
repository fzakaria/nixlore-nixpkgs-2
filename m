From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `plasma-run-with-systemd.service` fail when using `startplasma-wayland`
Date: Fri, 11 Aug 2023 00:54:39 +0000
Message-ID: <248443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248443
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

> Aug 10 15:17:37 nos systemd[1490]: Failed to start Run KDE Plasma via systemd.

`plasma-run-with-systemd.service` Failure entry in the log when using `startplasma-wayland`

I set its `wantedBy` to `graphical-session-pre.target` the error went away

### Steps To Reproduce
Steps to reproduce the behavior:
1. starting KDE with `startplasma-wayland` in a character environment
2. exec `journalctl -b -p3`

### Expected behavior
No errors occurred in the `plasma-run-with-systemd.service`

### Screenshots

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230808.41c7605`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248443
