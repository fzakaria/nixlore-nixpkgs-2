From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 23.05: gitea sets `custom/conf/app.ini` as read-only and fails startup
Date: Thu, 01 Jun 2023 19:20:30 +0000
Message-ID: <235442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235442
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gitea` fails to start as `custom/conf/app.ini` is not writeable:
```
2023/06/01 21:15:10 ...s/setting/setting.go:369:CreateOrAppendToCustomConf() [F] error saving to custom config: open /var/lib/gitea/custom/conf/app.ini: permission denied
```
I tried to make it writeable but it's reset to read-only each time the service starts.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Rebuild the configuration after moving from `22.11` to `23.05`

### Notify maintainers

@disassembler  @kolaente @ma27 @techknowlogick

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.110, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(giulio): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235442
