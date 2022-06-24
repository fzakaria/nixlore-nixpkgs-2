From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logrotate service does not use upstream systemd unit
Date: Fri, 24 Jun 2022 13:44:30 +0000
Message-ID: <178867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178867
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems that NixOS logrotate module manually defines `logrotate.service`: https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/services/logging/logrotate.nix#L388 

Upstream ships a `logrotate.service` with hardening options: https://github.com/logrotate/logrotate/blob/master/examples/logrotate.service

ArchLinux, OpenSUSE, Fedora and Debian are all using upstream `logrotate.service`. Is there a reason we are not following this trend and shipping a less hardened configuration?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `logrotate` service on NixOS.
2. `systemctl cat logrotate` and observe that it does not contain [upstream options](https://github.com/logrotate/logrotate/blob/master/examples/logrotate.service).

### Notify maintainers
@viric 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.1191.ccf8bdf7262`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - channels(erdnaxe): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178867
