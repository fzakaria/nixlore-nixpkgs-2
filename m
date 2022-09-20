From: "Shoshele" <Shoshele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireguard service unit is closed before network share mounted through it during shutdown/reboot, causing a systemd timeout
Date: Tue, 20 Sep 2022 23:43:42 +0000
Message-ID: <192150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192150
X-GitHub-Login: Shoshele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I use Wireguard to connect my laptop to my home server, from which I mount an NFS share. During a shutdown or reboot, the wireguard service unit is closed before the NFS share is dismounted, causing the shutdown process to hang for one minute and 30 seconds as the drive it is trying to dismount is now unreachable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a wireguard pipe between two computers.
2. Set up a NFS share on one computer and mount it on the other through the wireguard IP using configuration.nix
3. sudo shutdown now

### Expected behavior
Network shares should be dismounted before VPN connections (and other networking services) are closed. This can be solved by either making mount units for remote file systems require the VPN service if one exists, or by implementing a system similar to the conventional fstab option _netdev, which accomplishes the same thing in other distributions.

### Additional context
As an interim solution I've made a systemd service to stop the NFS mount as early as possible when a shutdown is started, but it would probably be preferable to let the fileSystems.options interpreter handle this.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nixos@bubbles:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.19, NixOS, 22.11 (Raccoon), 22.11pre409534.f677051b8dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos, nixos-stable-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192150
