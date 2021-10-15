From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emergency.service is broken & plymouth
Date: Fri, 15 Oct 2021 20:14:35 +0000
Message-ID: <141801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141801
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I believe the emergency.service is broken. See the following. Maybe files are in initrd, if so, just close the entry.

```
# cat /etc/systemd/system/emergency.service 
[Unit]
Description=Emergency Shell
Documentation=man:sulogin(8)
DefaultDependencies=no
Conflicts=shutdown.target
Conflicts=rescue.service
Before=shutdown.target
Before=rescue.service

[Service]
Environment=HOME=/root
WorkingDirectory=-/root
ExecStartPre=-/nix/store/awhbi51dcc75syznkg5lwamjxw60rr85-systemd-249.4/bin/plymouth --wait quit
ExecStart=-/nix/store/awhbi51dcc75syznkg5lwamjxw60rr85-systemd-249.4/lib/systemd/systemd-sulogin-shell emergency
Type=idle
StandardInput=tty-force
StandardOutput=inherit
StandardError=inherit
KillMode=process
IgnoreSIGPIPE=no
SendSIGHUP=yes
```

```
# find /nix/store/awhbi51dcc75syznkg5lwamjxw60rr85-systemd-249.4/bin/plymouth
find: ‘/nix/store/awhbi51dcc75syznkg5lwamjxw60rr85-systemd-249.4/bin/plymouth’: No such file or directory
```


nix-info -m
```
# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre322478.e4ef597edfd"`
 - channels(void): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141801
