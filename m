From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rescue.target is broken
Date: Mon, 18 Oct 2021 20:48:15 +0000
Message-ID: <142136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142136
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I think rescue.target is broken. The following is similar to init 1 in sysV.
```
# systemctl isolate rescue
Failed to start rescue.target: Transaction order is cyclic. See system logs for details.
See system logs and 'systemctl status rescue.target' for details.

# systemctl status rescue
○ rescue.service - Rescue Shell
     Loaded: loaded (/etc/systemd/system/rescue.service; linked; vendor preset: enabled)
     Active: inactive (dead)
       Docs: man:sulogin(8)
```


```
# nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre323695.9aeeb7574fb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142136
