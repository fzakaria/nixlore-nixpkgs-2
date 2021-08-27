From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mautrix-telegram cannot access `config.json` on first start
Date: Fri, 27 Aug 2021 09:03:49 +0000
Message-ID: <135884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135884
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`mautrix-telegram` cannot access (read/write) `config.json` on first start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `mautrix-telegram`
2. Launch systemd service

### Screenshots

```
Aug 27 10:56:54 architect mautrix-telegram-pre-start[4268]: Failed to overwrite the config in /var/lib/mautrix-telegram/config.json
Aug 27 10:56:54 architect mautrix-telegram-pre-start[4268]: Traceback (most recent call last):
Aug 27 10:56:54 architect mautrix-telegram-pre-start[4268]:   File "/nix/store/3l2wxi95z4b47y4al5n5kvsr0yrr4kq5-python3.8-mautrix-0.10.4/lib/python3.8/site-packages/mautrix>
Aug 27 10:56:54 architect mautrix-telegram-pre-start[4268]:     with open(self.path, 'w') as stream:
Aug 27 10:56:54 architect mautrix-telegram-pre-start[4268]: PermissionError: [Errno 13] Permission denied: '/var/lib/mautrix-telegram/config.json'
```

``` $ ls -lah /var/lib/mautrix-telegram
total 28K
drwxr-xr-x 2 65043 65043    3 Aug 27 11:01 .
drwx------ 5 root  root     5 Aug 27 10:56 ..
-r-------- 1 65043 65043 1.3K Aug 27 11:01 config.json
```

### Notify maintainers

@nyanloutre @ma27

### Metadata

```console
# nix-shell -p nix-info --run "nix-info -m"                                                                                                                          130 ↵
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.60, NixOS, 21.05.20210826.9d6766c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.05.2549.a1007637cea, home-manager-21.05, nixos-unstable-21.11pre304920.dd98b100651"`
 - channels(giulio): `""`
 - nixpkgs: `/nix/store/cay0sccxmpq5ajwxglxafkfgcpim1681-source`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135884
