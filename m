From: "mabequinho" <mabequinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulauncher, wrong executable path at shipped systemd user service.
Date: Sun, 26 Feb 2023 11:31:19 +0000
Message-ID: <218425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218425
X-GitHub-Login: mabequinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nix/store/xxxxxx-ulauncher-5.15.0/share/systemd/user/ulauncher.service has `ExecStart=env GDK_BACKEND=x11 /usr/bin/ulauncher --hide-window` instead of nix/store executable path.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install ulauncher
2. systemctl --user enable --now ulauncher.service

### Expected behavior
Launch ulauncher on the background

### Additional context
Installed using home-manager.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.95, NixOS, 23.05 (Stoat), 23.05.20230225.b1f87ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218425
