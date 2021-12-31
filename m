From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-pam creates dangling symlinks to chkpwd
Date: Fri, 31 Dec 2021 00:58:38 +0000
Message-ID: <152844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152844
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `linux-pam` package seems to have dangling symlinks created for `/{bin,sbin}/chkpwd` in system-path.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build a NixOS system

### Expected behavior

For dangling symlinks not to be created.

### Additional context

Build logs:
```
system-path> warning: creating dangling symlink `/nix/store/0bjx5xav3s5mn4d723ivf6n4h4ns7wi9-system-path//sbin/unix_chkpwd' -> `/nix/store/cvz2xhjznvh6dp7xz69f2ksmarq0wygj-linux-pam-1.5.1/sbin/unix_chkpwd' -> `/run/wrappers/bin/unix_chkpwd'
system-path> warning: creating dangling symlink `/nix/store/0bjx5xav3s5mn4d723ivf6n4h4ns7wi9-system-path//bin/unix_chkpwd' -> `/nix/store/cvz2xhjznvh6dp7xz69f2ksmarq0wygj-linux-pam-1.5.1/bin/unix_chkpwd' -> `/run/wrappers/bin/unix_chkpwd'
```

### Notify maintainers

n/a

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.87, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152844
