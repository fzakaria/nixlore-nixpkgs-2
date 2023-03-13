From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rootless podman service fails to start
Date: Mon, 13 Mar 2023 22:58:22 +0000
Message-ID: <221084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221084
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Systemd user service `podman.service` for rootless podman will show the following errors when started:
`Error: command required for rootless mode with multiple IDs: exec: "newuidmap": executable file not found in $PATH`

When I add `shadow` package to override the path of the systemd user service, a new error would occur:
```
newuidmap: write to uid_map failed: Operation not permitte
should have setuid or have filecaps setuid: exit status 1
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `virtualisation.podman.enable = true` in `/etc/nixos/configuration`
2. Start `podman.service` after login.

### Expected behavior

The user service `podman.service` should be started without error.

### Notify maintainers

@zowoq @pennae

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.2.5, NixOS, 23.05 (Stoat), 23.05pre462605.5a1dc8acd97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221084
