From: "justryanw" <justryanw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transmission service fails to start inside a container
Date: Tue, 03 Oct 2023 13:16:19 +0000
Message-ID: <258793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258793
X-GitHub-Login: justryanw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have transmission running inside a Nixos container which has been working without issue until I recently updated the system.
It now fails to start inside the container, I have tried deleting the container and all its data but the same issue exists when creating a new one. I have also tried creating the path "/run/transmission/run/host/.os-release-stage/" on both the host and container but it doesn't seem to care.

### Steps To Reproduce
Steps to reproduce the behavior:
Run transmission inside of a container

### Expected behavior
Transmission service starts and runs without issue

### Screenshots
Service status
```console
× transmission.service - Transmission BitTorrent Service
     Loaded: loaded (/etc/systemd/system/transmission.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Tue 2023-10-03 13:54:49 BST; 18s ago
   Duration: 26ms
    Process: 174 ExecStartPre=/nix/store/lgpmbcj1q3r8hd22zj7msf0jhcrf8y3w-transmission-prestart (code=exited, status=0/SUCCESS)
    Process: 192 ExecStart=/nix/store/9ynx7q44xs7vr2z723kxs4pp3dr1v968-transmission-3.00/bin/transmission-daemon -f -g /var/lib/transmission/.config/transmission-daemon (code=exited, status=226/NAMESPACE)
   Main PID: 192 (code=exited, status=226/NAMESPACE)
        CPU: 20ms

Oct 03 13:54:49 vpn systemd[1]: Starting Transmission BitTorrent Service...
Oct 03 13:54:49 vpn systemd[1]: Started Transmission BitTorrent Service.
Oct 03 13:54:49 vpn (n-daemon)[192]: Failed to create destination mount point node '/run/transmission/run/host/.os-release-stage/': Read-only file system
Oct 03 13:54:49 vpn (n-daemon)[192]: Failed to mount /run/systemd/propagate/.os-release-stage to /run/transmission/run/host/.os-release-stage/: No such file or directory
Oct 03 13:54:49 vpn (n-daemon)[192]: transmission.service: Failed to set up mount namespacing: /run/transmission/run/host/.os-release-stage/: No such file or directory
Oct 03 13:54:49 vpn (n-daemon)[192]: transmission.service: Failed at step NAMESPACE spawning /nix/store/9ynx7q44xs7vr2z723kxs4pp3dr1v968-transmission-3.00/bin/transmission-daemon: No such file or directory
Oct 03 13:54:49 vpn systemd[1]: transmission.service: Main process exited, code=exited, status=226/NAMESPACE
Oct 03 13:54:49 vpn systemd[1]: transmission.service: Failed with result 'exit-code'.
```
### Additional context
Here's where I have the container and transmission defined in my config.
https://github.com/justryanw/Flake/blob/master/containers/vpn.nix

### Notify maintainers
@astsmtl
@vcunat

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230929.f5892dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258793
