From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 23.05 KDE installer reboots after a period of inactivity
Date: Fri, 04 Aug 2023 22:40:42 +0000
Message-ID: <247238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247238
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After 20-30 minutes, the installer reboots itself. I think KDE is trying to sleep the system but there are hardware issues that cause it to fail and reboot instead. I'm not sure the installer should try to sleep the system (distinct from sleeping the monitors) if this is a problem that can happen, as it may bork long-running commands in attempt to rescue a system and degrade said system even further.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot the NixOS 23.05 KDE installer
2. Wait a while
3. Kaboom

### Expected behavior
I expect the installation media to not spontaneously reboot itself

### Additional context
The particular hardware I was on when I experienced this is a Minisforum UM790 Pro

### Notify maintainers

@tie, @ners, @vlinkz (sorry if any of these pings are inappropriate, these were scraped from git history)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.05 (Stoat), 23.05.2478.bd836ac5e5a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05.2478.bd836ac5e5a7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
`nixos-plasma5-23.05.2478.bd836ac5e5a7-x86_64-linux.iso`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247238
