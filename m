From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Parallels guest doesn't work
Date: Sat, 25 Jun 2022 23:07:54 +0000
Message-ID: <179117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179117
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`hardware.parallels.enable = true` doesn't enable parallels guest on kernel `5.15.47`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `hardware.parallels.enable = true`;
2. `nixos-rebuild switch`

### Expected behavior
Should work.

### Screenshots
```console
[catap@nixos:/etc/nixos]$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: cannot coerce null to a string

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/parallels-guest.nix:92:22:

           91|       serviceConfig = rec {
           92|         ExecStart = "${prl-tools}/sbin/prlfsmountd ${PIDFile}";
             |                      ^
           93|         ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /media";
(use '--show-trace' to show detailed location information)

[catap@nixos:/etc/nixos]$ uname -a
Linux nixos 5.15.47 #1-NixOS SMP Tue Jun 14 16:36:28 UTC 2022 x86_64 GNU/Linux

[catap@nixos:/etc/nixos]$ 
```
### Additional context
Add any other context about the problem here.

It requires kernel bigger than 4.15: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/linux-kernels.nix#L427

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179117
