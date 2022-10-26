From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman's systemd user service fails to start
Date: Wed, 26 Oct 2022 22:12:33 +0000
Message-ID: <197982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197982
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Podman's systemd user service fails to start

### Steps To Reproduce
Steps to reproduce the behavior:
1. `systemctl --user start podman`
2. `journalctl --user -e -u podman`

### Additional context
```console
Oct 27 00:03:29 astronaut systemd[2051]: Starting Podman API Service...
Oct 27 00:03:29 astronaut systemd[1024423]: podman.service: Failed to locate executable podman: No such file or directory
Oct 27 00:03:29 astronaut systemd[1024423]: podman.service: Failed at step EXEC spawning podman: No such file or directory
Oct 27 00:03:29 astronaut systemd[2051]: podman.service: Main process exited, code=exited, status=203/EXEC
Oct 27 00:03:29 astronaut systemd[2051]: podman.service: Failed with result 'exit-code'.
Oct 27 00:03:29 astronaut systemd[2051]: Failed to start Podman API Service.
```
### Notify maintainers

@NixOS/podman

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.11-xanmod1, NixOS, 22.05 (Quokka), 22.05.20221022.3933d8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/xc6s7iccz5nkm8vl9nybz698nq2ngxlc-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197982
