From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Open Razer failing to start
Date: Wed, 27 Apr 2022 05:21:49 +0000
Message-ID: <170571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170571
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing open razer and the module fails to start

[jrgiacone@nixos:~]$ systemctl status --user openrazer-daemon.service
× openrazer-daemon.service - Daemon to manage razer devices in userspace
     Loaded: loaded (/etc/systemd/user/openrazer-daemon.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Tue 2022-04-26 22:18:14 PDT; 1min 50s ago
       Docs: man:openrazer-daemon(8)
   Main PID: 41155 (code=exited, status=1/FAILURE)
        CPU: 73ms

Apr 26 22:18:14 nixos systemd[1440]: openrazer-daemon.service: Scheduled restart job, restart counter is at 5.
Apr 26 22:18:14 nixos systemd[1440]: Stopped Daemon to manage razer devices in userspace.
Apr 26 22:18:14 nixos systemd[1440]: openrazer-daemon.service: Start request repeated too quickly.
Apr 26 22:18:14 nixos systemd[1440]: openrazer-daemon.service: Failed with result 'exit-code'.
Apr 26 22:18:14 nixos systemd[1440]: Failed to start Daemon to manage razer devices in userspace.

### Steps to reproduce
add hardware.openrazer.enable = true; and add plugdev to your user's groups


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
jrgiacone@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05pre372658.6a323903ad0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(jrgiacone): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170571
