From: "mschneiderwng" <mschneiderwng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ulauncher: .ulauncher-toggle-wrapped wants /usr/bin/sh
Date: Thu, 09 Sep 2021 09:21:09 +0000
Message-ID: <137169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137169
X-GitHub-Login: mschneiderwng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
ulauncher-toggle expects  /usr/bin/sh

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `ulauncher`
2. run `ulauncher --hide-window `
3. run `ulauncher-toggle `

> /etc/profiles/per-user/me/bin/ulauncher-toggle: /nix/store/sxl12mx7a5d91qjhjrhky2hldh75abvf-ulauncher-5.11.0/bin/.ulauncher-toggle-wrapped: /usr/bin/sh: bad interpreter: No such file or directory
> /etc/profiles/per-user/me/bin/ulauncher-toggle: line 5: /nix/store/sxl12mx7a5d91qjhjrhky2hldh75abvf-ulauncher-5.11.0/bin/.ulauncher-toggle-wrapped: Success

### Notify maintainers
@aaronjanse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.13, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.05.2549.a1007637cea"`
 - channels(mschneider): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137169
